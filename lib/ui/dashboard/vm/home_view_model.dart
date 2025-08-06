import 'dart:async';
import 'dart:typed_data';
import 'dart:ui';

import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/constants/app_text_style.dart';
import 'package:base_flutter/constants/colors.dart';
import 'package:base_flutter/data/models/dashboard/dashboard_response.dart';
import 'package:base_flutter/ui/dashboard/navigator/home_navigator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:geocoding/geocoding.dart'
    show Placemark, placemarkFromCoordinates;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

import '../../../data/models/user_check_in_out/user_check_in_out_request.dart';
import '../../../data/network/api_response.dart';
import '../../common/loader_helper.dart';

class HomeViewModel extends BaseViewModel<HomeNavigator> {
  final Location _location = Location();
  LatLng? currentLocation;
  bool permissionGranted = false;
  String currentAddress = '';
  List<VenueList> venueList = [];

  bool isCheckingLocation = true; // for location and permission
  bool isLoading = false; // for API call

  Future<void> checkPermissionAndFetchLocation() async {
    isCheckingLocation = true;
    notifyListeners();
    try {
      debugPrint("🔍 Checking service and permissions...");

      // Check if location services are enabled
      bool serviceEnabled = await _location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await _location.requestService();
        if (!serviceEnabled) {
          debugPrint("❌ Location service not enabled");
          permissionGranted = false;
          isCheckingLocation = false;
          notifyListeners();
          return;
        }
      }

      // Check location permission
      PermissionStatus permissionStatus = await _location.hasPermission();
      if (permissionStatus == PermissionStatus.denied) {
        permissionStatus = await _location.requestPermission();
        if (permissionStatus != PermissionStatus.granted) {
          debugPrint("❌ Location permission not granted");
          permissionGranted = false;
          isCheckingLocation = false;
          notifyListeners();
          return;
        }
      }

      // Get the current location
      final locationData = await _location.getLocation();
      if (locationData.latitude != null && locationData.longitude != null) {
        currentLocation =
            LatLng(locationData.latitude!, locationData.longitude!);
        permissionGranted = true;
        try {
          List<Placemark> placemarks = await placemarkFromCoordinates(
            currentLocation!.latitude,
            currentLocation!.longitude,
          );

          if (placemarks.isNotEmpty) {
            final place = placemarks.first;
            currentAddress =
                "${place.name}, ${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.postalCode}, ${place.country}";
            debugPrint("📍 Current Address: $currentAddress");
          }
          callDashboardApi();
        } catch (e) {
          debugPrint("⚠️ Failed to get address: $e");
        }
        debugPrint("✅ Location fetched: $currentLocation");
      } else {
        debugPrint("⚠️ Location data null");
        permissionGranted = false;
      }

      notifyListeners();
    } catch (e) {
      debugPrint("🚨 Error getting location: $e");
      permissionGranted = false;
      notifyListeners();
    }
    isCheckingLocation = false;
    notifyListeners();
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
    final isNameVisible = venueList.length <= 10;
    for (int i = 0; i < venueList.length; i++) {
      final venue = venueList[i];
      if (venue.latitude != null && venue.longitude != null) {
        final label = isNameVisible ? venue.venueName : "#${venue.id}";
        allMarkers.add(
          Marker(
            markerId: MarkerId('venue_$i'),
            position: LatLng(
                double.parse(venue.latitude!), double.parse(venue.longitude!)),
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
  }) async {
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

  double radius = 10;

  void updateRadius(double value) {
    radius = value;
    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 500), () {
      callDashboardApi(); // Call your API here
    });
    notifyListeners();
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
  ApiResponse<String> userCheckInOutResponse = ApiResponse.stopped();

  Future<void> callDashboardApi() async {
    if (!permissionGranted || currentLocation == null) return;
    _setDashboardResponse(ApiResponse.loading());
    isLoading = true;

    webApi
        .getDashboard(queryData: {
          "lat": 28.459902 /*currentLocation?.latitude*/,
          "long": 77.077301 /*currentLocation?.longitude*/,
          "radius": radius,
          "search": searchQuery
        })
        .then((value) => onDashboardSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setDashboardResponse(ApiResponse<DashboardResponse> response) {
    dashboardResponse = response;
    notifyListeners();
  }

  onDashboardSuccess(DashboardResponse response) async {
    _setDashboardResponse(ApiResponse.completed(response));
    isLoading = false;
    venueList = response.venueList ?? [];
    await loadMarkers(); // 💥 Load markers after getting venue data
  }

  Future<void> callUserCheckInOut([int? venueId]) async {
    _setCheckInOutResponse(ApiResponse.loading());
    notifyListeners();
    webApi
        .userCheckInOut(UserCheckInOutRequest(venueId: venueId, type: 1))
        .then((value) => onCheckInOutSuccess(value))
        .onError((error, stackTrace) => onError(error.toString()));
  }

  _setCheckInOutResponse(ApiResponse<String> response) {
    userCheckInOutResponse = response;
    notifyListeners();
  }

  onCheckInOutSuccess(String response) async {
    _setCheckInOutResponse(ApiResponse.completed(response));
  }

  onError(String message) {
    _setDashboardResponse(ApiResponse.error(message));
    isLoading = false;
    getNavigator().onError(message);
  }
}
