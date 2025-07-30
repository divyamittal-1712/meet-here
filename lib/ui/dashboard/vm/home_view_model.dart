import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/ui/dashboard/navigator/home_navigator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class HomeViewModel extends BaseViewModel<HomeNavigator>{
  bool permissionGranted = true;
  LatLng? currentLocation;

  final Location _location = Location();

  Future<void> checkPermissionAndFetchLocation() async {
    final hasPermission = await _location.hasPermission();
    if (hasPermission == PermissionStatus.denied) {
      final requestResult = await _location.requestPermission();
      if (requestResult != PermissionStatus.granted) {
        permissionGranted = false;
        notifyListeners();
        return;
      }
    }

    final enabled = await _location.serviceEnabled();
    if (!enabled) {
      final serviceEnabled = await _location.requestService();
      if (!serviceEnabled) {
        permissionGranted = false;
        notifyListeners();
        return;
      }
    }

    final locationData = await _location.getLocation();
    currentLocation = LatLng(locationData.latitude!, locationData.longitude!);
    permissionGranted = true;
    notifyListeners();
  }
}