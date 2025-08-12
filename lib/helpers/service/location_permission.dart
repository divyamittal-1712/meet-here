import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';

class PermissionResult {
  final bool locationWhenInUse;
  final bool locationAlways;     // background
  final bool notifications;
  final bool serviceEnabled;

  const PermissionResult({
    required this.locationWhenInUse,
    required this.locationAlways,
    required this.notifications,
    required this.serviceEnabled,
  });

  bool get okForForeground => serviceEnabled && locationWhenInUse;
  bool get okForBackground => okForForeground && locationAlways;
}

Future<PermissionResult> ensurePermissions({bool needBackground = true}) async {
  // 1) Location services (GPS) on?
  final serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    // Tip: show a dialog to explain why; then open settings
    // await Geolocator.openLocationSettings();
    // Don’t return yet; user might turn it on later; we report the status.
  }

  // 2) Foreground location (WhenInUse)
  LocationPermission p = await Geolocator.checkPermission();
  if (p == LocationPermission.denied) {
    p = await Geolocator.requestPermission();
  }
  if (p == LocationPermission.deniedForever) {
    // User must go to settings
    // await openAppSettings();
    return PermissionResult(
      locationWhenInUse: false,
      locationAlways: false,
      notifications: await _requestNotificationsIfNeeded(),
      serviceEnabled: serviceEnabled,
    );
  }

  final whenInUseGranted = (p == LocationPermission.whileInUse || p == LocationPermission.always);

  // 3) Background (Always)
  bool alwaysGranted = false;
  if (needBackground) {
    if (Platform.isAndroid) {
      // On Android 10+ this shows the “Allow all the time” dialog.
      final bg = await Permission.locationAlways.request();
      alwaysGranted = bg.isGranted;
      // if not granted, you can nudge:
      // if (!alwaysGranted) await openAppSettings();
    } else if (Platform.isIOS) {
      // iOS requires WhenInUse first, then Always.
      // permission_handler abstracts this as locationAlways:
      final bg = await Permission.locationAlways.request();
      alwaysGranted = bg.isGranted;
    }
  }

  // 4) Notifications (Android 13+ / iOS)
  final notiOk = await _requestNotificationsIfNeeded();

  return PermissionResult(
    locationWhenInUse: whenInUseGranted,
    locationAlways: !needBackground ? true : alwaysGranted,
    notifications: notiOk,
    serviceEnabled: serviceEnabled,
  );
}

Future<bool> _requestNotificationsIfNeeded() async {
  final status = await Permission.notification.request();
  return status.isGranted || status.isLimited;
}
