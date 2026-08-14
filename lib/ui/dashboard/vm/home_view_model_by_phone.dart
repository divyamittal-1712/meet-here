import 'dart:async';
import 'dart:typed_data';
import 'dart:ui';

import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/models/dashboard/dashboard_response.dart';
import 'package:base_flutter/ui/dashboard/navigator/home_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:geocoding/geocoding.dart'
    show Placemark, placemarkFromCoordinates;
import 'package:geofencing_api/geofencing_api.dart' as gf;
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' hide LocationAccuracy;

import '../../../data/models/user_check_in_out/user_check_in_out_request.dart';
import '../../../data/network/api_response.dart';
import '../../../helpers/mixin/auth_mixin.dart';
import '../../../helpers/service/geofencing_manager.dart';
import '../../../helpers/service/geofencing_service.dart';
import '../../../helpers/service/location_permission.dart';
import '../../../helpers/service/notification.dart';


class HomeViewModel extends BaseViewModel<HomeNavigator> {
  LatLng? currentLocation;
  bool permissionGranted = false;
  String currentAddress = '';
  List<VenueList> venueList = [];
  List<VenueList> visibleVenues = [];

  bool isCheckingLocation = true;
  bool isLoading = false;

  final GeofenceManager _geofence = GeofenceManager.I;
  double radiusMiles = 5;
  double get radiusMeters => radiusMiles * 1609.34;

  Set<Circle> circles = {};
  Set<Marker> markers = {};
  bool markersLoaded = false;

  String? _activeVenueId; // only one active venue
  StreamSubscription<Position>? _posSub;
  Timer? _pollTimer;
  Timer? _debounce;

  LatLng? _lastApiLocation;
  DateTime? _lastApiCallTime;

  bool _disposed = false;

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _pollTimer?.cancel();
    _posSub?.cancel();
    _debounce?.cancel();
    super.dispose();
  }

  void _safeNotify() {
    if (!_disposed) notifyListeners();
  }

  // ------------------ Initialization ------------------
  Future<void> init() async {
    // await Notifications.init();
    // await Notifications.requestPermissions();
    await checkPermissionAndFetchLocation();
    await _loadInitialPosition();
    _startForegroundWatcher();
  }

  String searchQuery = '';

  void updateSearchQuery(String value) {
    searchQuery = value;
    notifyListeners();
    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 500), () {
      callDashboardApi(); // Call your API here
    });
  }

  Future<void> checkPermissionAndFetchLocation() async {
    isCheckingLocation = true;
    _safeNotify();

    try {
      final pr = await ensurePermissions(needBackground: true);
      if (!pr.okForForeground) {
        permissionGranted = false;
        isCheckingLocation = false;
        _safeNotify();
        return;
      }

      permissionGranted = true;

      final pos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.best,
          timeLimit: const Duration(seconds: 12));
      currentLocation = LatLng(pos.latitude, pos.longitude);

      try {
        final placemarks = await placemarkFromCoordinates(
            currentLocation!.latitude, currentLocation!.longitude);
        if (placemarks.isNotEmpty) {
          final p = placemarks.first;
          currentAddress =
          "${p.name}, ${p.street}, ${p.locality}, ${p.administrativeArea}, ${p.postalCode}, ${p.country}";
        }
      } catch (_) {}

      await _fetchVenuesIfNeeded();
    } catch (_) {
      permissionGranted = false;
    } finally {
      isCheckingLocation = false;
      _safeNotify();
    }
  }

  Future<void> _loadInitialPosition() async {
    final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    if (_disposed) return;
    currentLocation = LatLng(pos.latitude, pos.longitude);
  }

  // ------------------ Backend API with throttling ------------------
  Future<void> _fetchVenuesIfNeeded() async {
    if (currentLocation == null) return;

    final now = DateTime.now();
    final movedEnough = _lastApiLocation == null
        ? true
        : Geolocator.distanceBetween(
        currentLocation!.latitude,
        currentLocation!.longitude,
        _lastApiLocation!.latitude,
        _lastApiLocation!.longitude) >
        100;

    final timePassed = _lastApiCallTime == null
        ? true
        : now.difference(_lastApiCallTime!).inMinutes >= 15;

    if (!movedEnough && !timePassed) return;

    _lastApiLocation = currentLocation;
    _lastApiCallTime = now;

    await callDashboardApi();
  }

  ApiResponse<DashboardResponse> dashboardResponse = ApiResponse.stopped();
  Future<void> callDashboardApi() async {
    if (!permissionGranted || currentLocation == null || _disposed) return;
    print("🔹 callDashboardApi() triggered");

    _setDashboardResponse(ApiResponse.loading());
    isLoading = true;
    _safeNotify();

    webApi
        .getDashboard(queryData: {
      "lat": currentLocation?.latitude,
      "long": currentLocation?.longitude,
      "radius": radiusMiles.toStringAsFixed(2),
      "search": searchQuery
    })
        .then((value) => onDashboardSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setDashboardResponse(ApiResponse<DashboardResponse> response) {
    dashboardResponse = response;
    _safeNotify();
  }

  onDashboardSuccess(DashboardResponse response) async {
    if (_disposed) return;
    _setDashboardResponse(ApiResponse.completed(response));
    isLoading = false;
    venueList = response.venueList ?? [];
    _applyRadiusFilter();
    await _registerGeofences();
    loadMarkers();
  }

  onError(String message) {
    _setDashboardResponse(ApiResponse.error(message));
    if (_disposed) return;
    isLoading = false;
    getNavigator().onError(message);
  }

  // ------------------ Radius filter ------------------
  void _applyRadiusFilter() {
    if (currentLocation == null || _disposed) return;

    visibleVenues = venueList.where((v) {
      if (v.latitude == null || v.longitude == null) return false;
      final effectiveRadius = (v.radius ?? 10).clamp(10, double.infinity);
      final d = Geolocator.distanceBetween(
          currentLocation!.latitude,
          currentLocation!.longitude,
          v.latitude!,
          v.longitude!);
      print("📏 Distance to ${v.venueName}: ${d.toStringAsFixed(1)}m");
      return d <= effectiveRadius;
    }).toList();

    // Update map circle
    circles = {
      if (currentLocation != null)
        Circle(
          circleId: const CircleId('radius'),
          center: currentLocation!,
          radius: radiusMeters,
          strokeWidth: 2,
          fillColor: const Color(0x443A86FF),
          strokeColor: const Color(0xFF3A86FF),
        ),
    };
    print("✅ Visible venues: ${visibleVenues.map((v) => v.venueName).toList()}");
    _safeNotify();
  }

  // ------------------ Marker loader ------------------
  Future<void> loadMarkers() async {
    final allMarkers = <Marker>{};

    if (currentLocation != null) {
      allMarkers.add(Marker(
        markerId: const MarkerId('current_location'),
        position: currentLocation!,
        infoWindow: const InfoWindow(title: "You are here"),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ));
    }

    for (int i = 0; i < visibleVenues.length; i++) {
      final v = visibleVenues[i];
      if (v.latitude != null && v.longitude != null) {
        allMarkers.add(Marker(
          markerId: MarkerId('venue_$i'),
          position: LatLng(v.latitude!, v.longitude!),
          infoWindow: InfoWindow(title: v.venueName),
        ));
      }
    }

    markers = allMarkers;
    markersLoaded = true;
    _safeNotify();
  }

  // ------------------ Foreground watcher ------------------
  void _startForegroundWatcher() {
    _posSub?.cancel();
    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    _posSub = Geolocator.getPositionStream(locationSettings: settings)
        .listen((p) async {
      if (_disposed) return;
      currentLocation = LatLng(p.latitude, p.longitude);
      _applyRadiusFilter();
      _safeNotify();
      await _autoEnterExitTick();
      await _fetchVenuesIfNeeded();
    });

    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      if (_disposed) return;
      try {
        final p = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.best);
        currentLocation = LatLng(p.latitude, p.longitude);
        _applyRadiusFilter();
        _safeNotify();
        await _autoEnterExitTick();
        await _fetchVenuesIfNeeded();
      } catch (_) {}
    });
  }

  bool _isInside(VenueList v, LatLng p) {
    final d = Geolocator.distanceBetween(
        p.latitude, p.longitude, v.latitude!, v.longitude!);
    return d <= (v.radius ?? 10);
  }

  Future<void> _autoEnterExitTick() async {
    if (currentLocation == null || visibleVenues.isEmpty) return;
    print("🌍 Checking enter/exit for currentLocation: $currentLocation");

    // Exit previous
    if (_activeVenueId != null) {
      final current = visibleVenues.firstWhere(
              (v) => v.id.toString() == _activeVenueId,
          orElse: () => VenueList(id: 0, venueName: '_missing', latitude: 0, longitude: 0, radius: 0));
      if (current.id != 0 && !_isInside(current, currentLocation!)) {
        print("🚪 Exiting ${current.venueName}");
        _activeVenueId = null;
        // await Notifications.show('Goodbye from ${current.venueName}',
        //     'You exited ${current.venueName}.');
        callUserCheckInOut(current.id.toString(), 2);
      }
    }

    // Enter new
    for (final v in visibleVenues) {
      if (_isInside(v, currentLocation!) && _activeVenueId != v.id.toString()) {
        print("🏁 Entering ${v.venueName}");
        _activeVenueId = v.id.toString();
        // await Notifications.show('Welcome to ${v.venueName}',
        //     'You entered ${v.venueName}.');
        callUserCheckInOut(v.id.toString(), 1);
        break;
      }
    }
  }

  Future<void> _registerGeofences() async {
    final regions = visibleVenues
        .where((v) => v.latitude != null && v.longitude != null && v.radius != null)
        .map((v) => gf.GeofenceRegion.circular(
      id: v.id.toString(),
      center: gf.LatLng(v.latitude!, v.longitude!),
      radius: (v.radius ?? 10).clamp(10, double.infinity),
      loiteringDelay: 300000,
      data: {
        'name': v.venueName,
        'enterMsg': 'Welcome to ${v.venueName}',
        'exitMsg': 'Goodbye from ${v.venueName}',
      },
    ))
        .toSet();

    _activeVenueId = null;
    await _geofence.start(regions);
  }
}
