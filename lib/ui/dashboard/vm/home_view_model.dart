import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/ui/dashboard/navigator/home_navigator.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class HomeViewModel extends BaseViewModel<HomeNavigator> {
  final Location _location = Location();
  LatLng? currentLocation;
  bool permissionGranted = true;

  Future<void> checkPermissionAndFetchLocation() async {
    try {
      debugPrint("🔍 Checking service and permissions...");

      // Check if location services are enabled
      bool serviceEnabled = await _location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await _location.requestService();
        if (!serviceEnabled) {
          debugPrint("❌ Location service not enabled");
          permissionGranted = false;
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
          notifyListeners();
          return;
        }
      }

      // Get the current location
      final locationData = await _location.getLocation();
      if (locationData.latitude != null && locationData.longitude != null) {
        currentLocation = LatLng(locationData.latitude!, locationData.longitude!);
        permissionGranted = true;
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
  }
}
