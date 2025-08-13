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
  final Location _location = Location();
  LatLng? currentLocation;
  bool permissionGranted = false;
  String currentAddress = '';
  List<VenueList> venueList = [];

  bool isCheckingLocation = true; // for location and permission
  bool isLoading = false; // for API call

  final GeofenceManager _geofence = GeofenceManager();
  double radiusMiles = 5;

  double get radiusMeters => radiusMiles * 1609.34;
  Set<Circle> circles = {};
  List<VenueList> visibleVenues = [];

  // One-venue-at-a-time gate
  String? _activeVenueId;
  StreamSubscription<Position>? _posSub;

  bool _disposed = false;

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;

    _pollTimer?.cancel();
    _posSub?.cancel();
    _debounce?.cancel();
    _geofence.stop(); // fire-and-forget is fine

    super.dispose();
  }

  void _safeNotify() {
    if (!_disposed) notifyListeners();
  }

  // // ===== Lifecycle =====
  Future<void> init() async {
    await Notifications.init();
    await Notifications.requestPermissions();

    await checkPermissionAndFetchLocation();
    await _loadInitialPosition();

    await _geofence.initialize(onEvent: _onGeofenceEvent);

    // immediate check if starting inside
    _startForegroundWatcher();
  }
  String? profileImage;
  void profileImageSet() async {
     profileImage =  await AuthMixin.getProfileImage();
     notifyListeners();
     print("profileImage $profileImage");
  }

  // Future<void> checkPermissionAndFetchLocation() async {
  //   isCheckingLocation = true;
  //   notifyListeners();
  //   try {
  //     debugPrint("🔍 Checking service and permissions...");
  //
  //     // Check if location services are enabled
  //     bool serviceEnabled = await _location.serviceEnabled();
  //     if (!serviceEnabled) {
  //       serviceEnabled = await _location.requestService();
  //       if (!serviceEnabled) {
  //         debugPrint("❌ Location service not enabled");
  //         permissionGranted = false;
  //         isCheckingLocation = false;
  //         notifyListeners();
  //         return;
  //       }
  //     }
  //
  //     // Check location permission
  //     PermissionStatus permissionStatus = await _location.hasPermission();
  //     if (permissionStatus == PermissionStatus.denied) {
  //       permissionStatus = await _location.requestPermission();
  //       if (permissionStatus != PermissionStatus.granted) {
  //         debugPrint("❌ Location permission not granted");
  //         permissionGranted = false;
  //         isCheckingLocation = false;
  //         notifyListeners();
  //         return;
  //       }
  //     }
  //
  //     // Get the current location
  //     final locationData = await _location.getLocation();
  //     if (locationData.latitude != null && locationData.longitude != null) {
  //       currentLocation =
  //           LatLng(locationData.latitude!, locationData.longitude!);
  //       permissionGranted = true;
  //       try {
  //         List<Placemark> placemarks = await placemarkFromCoordinates(
  //           currentLocation!.latitude,
  //           currentLocation!.longitude,
  //         );
  //
  //         if (placemarks.isNotEmpty) {
  //           final place = placemarks.first;
  //           currentAddress =
  //           "${place.name}, ${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.postalCode}, ${place.country}";
  //           debugPrint("📍 Current Address: $currentAddress");
  //         }
  //         callDashboardApi();
  //       } catch (e) {
  //         debugPrint("⚠️ Failed to get address: $e");
  //       }
  //       debugPrint("✅ Location fetched: $currentLocation");
  //     } else {
  //       debugPrint("⚠️ Location data null");
  //       permissionGranted = false;
  //     }
  //
  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("🚨 Error getting location: $e");
  //     permissionGranted = false;
  //     notifyListeners();
  //   }
  //   isCheckingLocation = false;
  //   notifyListeners();
  // }

  Future<void> checkPermissionAndFetchLocation() async {
    isCheckingLocation = true;
    notifyListeners();
    _safeNotify();
    try {
      // Ask once, with a clear need for BG (you do geofencing).
      final pr = await ensurePermissions(needBackground: true);
      _safeNotify();
      if (!pr.serviceEnabled) {
        // Show UI telling the user to enable location services.
        // await Geolocator.openLocationSettings();
      }

      if (!pr.okForForeground) {
        permissionGranted = false;
        isCheckingLocation = false;
        notifyListeners();
        return;
      }

      permissionGranted = true;

      // Fetch current position with a timeout and good accuracy.
      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
        timeLimit: const Duration(seconds: 12),
      );
      currentLocation = LatLng(pos.latitude, pos.longitude);

      // Reverse geocode (optional)
      try {
        final placemarks = await placemarkFromCoordinates(
          currentLocation!.latitude,
          currentLocation!.longitude,
        );
        if (placemarks.isNotEmpty) {
          final p = placemarks.first;
          currentAddress =
              "${p.name}, ${p.street}, ${p.locality}, ${p.administrativeArea}, ${p.postalCode}, ${p.country}";
        }
      } catch (_) {
        /* non-fatal */
      }

      // Now that we have a position, call your API.
      await callDashboardApi();
    } catch (e) {
      permissionGranted = false;
      _safeNotify();
      // log e if needed
    } finally {
      isCheckingLocation = false;
      _safeNotify();
      notifyListeners();
    }
  }

  Future<void> _loadInitialPosition() async {
    // For testing you can pin your location:
    final pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    if (_disposed) return;
    currentLocation = LatLng(pos.latitude, pos.longitude);
    // currentLocation = LatLng(28.454700, 77.086018);
  }

  Set<Marker> markers = {};
  bool markersLoaded = false;

  Future<void> loadMarkers() async {
    final allMarkers = <Marker>{};

    // 🔴 Current location marker (red)
    if (currentLocation != null) {
      final currentIcon = await createVenueMarker(
        title: "You are here",
        bgColor: Colors.red,
        textColor: AppColors.white,
      );
      allMarkers.add(
        Marker(
          markerId: const MarkerId('current_location'),
          position: currentLocation!,
          icon: currentIcon,
          infoWindow: const InfoWindow(title: "You are here"),
        ),
      );
    }

    // 🔵 Other location markers (blue)
    final isNameVisible = venueList.length <= 3;
    for (int i = 0; i < venueList.length; i++) {
      final venue = venueList[i];
      if (venue.latitude != null && venue.longitude != null) {
        final label = isNameVisible ? venue.venueName : "#${venue.id}";
        allMarkers.add(
          Marker(
            markerId: MarkerId('venue_$i'),
            position: LatLng(venue.latitude!, venue.longitude!),
            icon: await createVenueMarker(
                title: label,
                count: 20,
                bgColor: AppColors.whiteE9,
                textColor: AppColors.black37,
                tintColor: AppColors.primaryColor),
            infoWindow: InfoWindow(title: label),
          ),
        );
      }
    }

    markers = allMarkers;
    markersLoaded = true;
    notifyListeners();
  }

  Future<BitmapDescriptor> createVenueMarker({
    String? title,
    int? count,
    Color bgColor = const Color(0xFF514EA1),
    Color textColor = Colors.white,
    Color tintColor = Colors.white,
  }) async
  {
    const double maxWidth = 220;
    const double minWidth = 100;
    const double height = 70;
    const double cornerRadius = 24.0;
    const double pointerHeight = 10.0;
    const double iconSize = 24.0;
    const double paddingHorizontal = 12.0;
    const double spacing = 12.0;
    // Prepare count text
    final countText = count != null ? "/$count" : "";
    final countSpan = TextSpan(
      text: countText,
      style: AppTextStyles.text4_16.copyWith(
        color: textColor,
        fontWeight: FontWeight.w700,
      ),
    );
    final countTp =
        TextPainter(text: countSpan, textDirection: TextDirection.ltr);
    countTp.layout();

    // Prepare venue name text (single line, ellipsis)
    final nameSpan = TextSpan(
      text: title ?? "",
      style: AppTextStyles.text4_16.copyWith(color: textColor),
    );
    final nameTp = TextPainter(
      text: nameSpan,
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
    );
    nameTp.layout(
        maxWidth: maxWidth -
            iconSize -
            spacing -
            paddingHorizontal * 2 -
            countTp.width);

    // Total content width
    double calculatedWidth = paddingHorizontal +
        iconSize +
        spacing +
        nameTp.width +
        countTp.width +
        paddingHorizontal;

    // Clamp width between min and max
    final double canvasWidth = calculatedWidth.clamp(minWidth, maxWidth);
    final recorder = PictureRecorder();
    final canvas = Canvas(recorder);

    // 🔷 Background speech bubble path
    final paint = Paint()..color = bgColor;
    final path = Path()
      ..moveTo(cornerRadius, 0)
      ..lineTo(canvasWidth - cornerRadius, 0)
      ..quadraticBezierTo(canvasWidth, 0, canvasWidth, cornerRadius)
      ..lineTo(canvasWidth, height - cornerRadius - pointerHeight)
      ..quadraticBezierTo(canvasWidth, height - pointerHeight,
          canvasWidth - cornerRadius, height - pointerHeight)
      ..lineTo(canvasWidth / 2 + 10, height - pointerHeight)
      ..lineTo(canvasWidth / 2, height)
      ..lineTo(canvasWidth / 2 - 10, height - pointerHeight)
      ..lineTo(cornerRadius, height - pointerHeight)
      ..quadraticBezierTo(
          0, height - pointerHeight, 0, height - cornerRadius - pointerHeight)
      ..lineTo(0, cornerRadius)
      ..quadraticBezierTo(0, 0, cornerRadius, 0)
      ..close();

    canvas.drawShadow(path, Colors.black26, 4.0, true);
    canvas.drawPath(path, paint);

    // 🔶 Draw location icon with tint
    final ByteData iconBytes =
        await rootBundle.load('assets/images/location.png');
    final codec = await instantiateImageCodec(iconBytes.buffer.asUint8List(),
        targetHeight: iconSize.toInt(), targetWidth: iconSize.toInt());
    final frame = await codec.getNextFrame();
    if (_disposed) return BitmapDescriptor.defaultMarker; // guard
    final icon = frame.image;

    final Paint paintIcon = Paint()
      ..colorFilter = ColorFilter.mode(tintColor, BlendMode.srcIn);

    canvas.drawImage(icon, const Offset(paddingHorizontal, 20), paintIcon);

    final double textX = paddingHorizontal + iconSize + spacing;
    final double textY = 22;

    nameTp.paint(canvas, Offset(textX, textY));
    countTp.paint(canvas, Offset(textX + nameTp.width, textY));

    // 📦 Convert to image and return BitmapDescriptor
    final img = await recorder
        .endRecording()
        .toImage(canvasWidth.toInt(), (height + pointerHeight).toInt());
    final data = await img.toByteData(format: ImageByteFormat.png);

    return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }

  // ===== Commands =====
  Future<void> setRadiusMiles(double miles) async {
    radiusMiles = miles;
    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 500), () {
      if (_disposed) return;
      callDashboardApi(); // Call your API here
    });
    notifyListeners();
  }

  Future<void> reRegisterGeofencesAndTick() async {
    await _registerGeofences();
    await _autoEnterExitTick();
  }

  String searchQuery = '';
  Timer? _debounce;

  void updateSearchQuery(String value) {
    searchQuery = value;
    notifyListeners();
    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 500), () {
      callDashboardApi(); // Call your API here
    });
  }

  ApiResponse<DashboardResponse> dashboardResponse = ApiResponse.stopped();

  Future<void> callDashboardApi() async {
    if (!permissionGranted || currentLocation == null || _disposed) return;
    _setDashboardResponse(ApiResponse.loading());
    isLoading = true;
    _safeNotify();

    webApi
        .getDashboard(queryData: {
          "lat": /*28.459902*/ currentLocation?.latitude,
          "long": /*77.077301*/ currentLocation?.longitude,
          "radius": radiusMiles.toStringAsFixed(2),
          "search": searchQuery
        })
        .then((value) => onDashboardSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setDashboardResponse(ApiResponse<DashboardResponse> response) {
    dashboardResponse = response;
    _safeNotify();
    notifyListeners();
  }

  onDashboardSuccess(DashboardResponse response) async {
    if (_disposed) return;
    _setDashboardResponse(ApiResponse.completed(response));
    isLoading = false;
    venueList = response.venueList ?? [];
    _applyRadiusFilter();
    await reRegisterGeofencesAndTick();
    // await loadMarkers(); // 💥 Load markers after getting venue data
  }

  onError(String message) {
    _setDashboardResponse(ApiResponse.error(message));
    if (_disposed) return;
    isLoading = false;
    getNavigator().onError(message);
  }

  void _applyRadiusFilter() {
    if (currentLocation == null || _disposed) return;

    visibleVenues = venueList.where((v) {
      if (v.latitude == null || v.longitude == null) return false;
      final d = Geolocator.distanceBetween(
        currentLocation!.latitude,
        currentLocation!.longitude,
        v.latitude!,
        v.longitude!,
      );
      return d <= radiusMeters;
    }).toList();

    loadMarkers();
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
    _safeNotify();
    notifyListeners();
    // _logGeofenceMath(); // see INSIDE/OUTSIDE in console
  }

  void _logGeofenceMath() {
    if (currentLocation == null) {
      debugPrint('❌ currentLocation is NULL');
      return;
    }
    for (final v in visibleVenues) {
      final d = Geolocator.distanceBetween(
        currentLocation!.latitude,
        currentLocation!.longitude,
        v.latitude!,
        v.longitude!,
      );
      final inside = d <= (v.radius ?? 0);
      debugPrint('📏 ${v.id} "${v.venueName}": d=${d.toStringAsFixed(1)}m, '
          'radius=${v.radius} → ${inside ? 'INSIDE' : 'OUTSIDE'}');
    }
  }

  Future<void> _registerGeofences() async {
    if (_disposed) return;
    final regions = visibleVenues
        .where((v) =>
            v.latitude != null && v.longitude != null && v.radius != null)
        .map((v) => gf.GeofenceRegion.circular(
              id: v.id.toString(),
              // normalize ids to String
              center: gf.LatLng(v.latitude!, v.longitude!),
              radius: v.radius!,
              // int is safer
              loiteringDelay: 300000,
              data: {
                'name': v.venueName,
                'enterMsg': 'Welcome to ${v.venueName}',
                'exitMsg': 'Goodbye from ${v.venueName}',
              },
            ))
        .toSet();

    _activeVenueId = null; // reset “single active”
    await _geofence.start(regions);
  }

  // Background geofence callbacks
  Future<void> _onGeofenceEvent(gf.GeofenceRegion region,
      gf.GeofenceStatus status, gf.Location loc) async {
    // if (_disposed) return;
    final data = region.data as Map<String, dynamic>? ?? const {};
    final name = data['name'] as String? ?? region.id;
    final enter = data['enterMsg'] as String? ?? 'You entered $name.';
    final exit = data['exitMsg'] as String? ?? 'You exited $name.';

    debugPrint('🔔 Geofence event: id=${region.id} status=$status');
    switch (status) {
      case gf.GeofenceStatus.enter:
        // one-venue-at-a-time
        if (_activeVenueId == null) {
          _activeVenueId = region.id;
          await Notifications.show('Welcome to $name', enter);
          print("userEnter ${region.id}");
          callUserCheckInOut(region.id,1);
        }
        break;
      case gf.GeofenceStatus.exit:
        if (_activeVenueId == region.id) {
          _activeVenueId = null;
          await Notifications.show('Goodbye from $name', exit);
          print("userEnter ${region.id}");
          callUserCheckInOut(region.id,2);
        }
        break;
      case gf.GeofenceStatus.dwell:
        break;
      default:
        break;
    }
  }

  Timer? _pollTimer;

  // Foreground watcher (instant enter/exit while app open)
  void _startForegroundWatcher() {
    _posSub?.cancel();
    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );
    _posSub = Geolocator.getPositionStream(locationSettings: settings).listen(
      (p) async {
        if (_disposed) return;
        currentLocation = LatLng(p.latitude, p.longitude);
        // currentLocation = LatLng(28.454700, 77.086018);
        _applyRadiusFilter(); // keeps markers/circle fresh
        _safeNotify();
        await _autoEnterExitTick();
      },
    );
    // Fallback poll every 5s in case stream is quiet
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      if (_disposed) return;
      try {
        final p = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.best);
        currentLocation = LatLng(p.latitude, p.longitude);
        // currentLocation = LatLng(28.454700, 77.086018);
        _applyRadiusFilter();
        _safeNotify();
        await _autoEnterExitTick();
      } catch (_) {}
    });
  }

  bool _isInside(VenueList v, LatLng p) {
    final d = Geolocator.distanceBetween(
        p.latitude, p.longitude, v.latitude!, v.longitude!);
    return d <= v.radius!;
  }

  /// Enforce "only one active venue at a time" in foreground, too.
  Future<void> _autoEnterExitTick() async {
    if (currentLocation == null || visibleVenues.isEmpty) return;

    if (_activeVenueId != null) {
      final current = visibleVenues.firstWhere(
        (v) => v.id.toString() == _activeVenueId, // normalize
        orElse: () => VenueList(
            id: 0, venueName: '_missing', latitude: 0, longitude: 0, radius: 0),
      );
      // final stillInside = _isInside(current, currentLocation!);
      if (current.id != 0) {
        final stillInside = _isInside(current, currentLocation!);
        if (!stillInside) {
          _activeVenueId = null;
          await Notifications.show('Goodbye from ${current.venueName}',
              'You exited ${current.venueName}.');

          callUserCheckInOut(current.id.toString(),2);
        }
        return;
      }
    }

    for (final v in visibleVenues) {
      if (_isInside(v, currentLocation!)) {
        _activeVenueId = v.id.toString();
        await Notifications.show(
            'Welcome to ${v.venueName}', 'You entered ${v.venueName}.');
        callUserCheckInOut(v.id.toString(),1);
        break;
      }
    }
  }
}
