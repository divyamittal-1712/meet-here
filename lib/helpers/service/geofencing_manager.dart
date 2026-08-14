import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:geofencing_api/geofencing_api.dart' as gf;

import '../background_api.dart';
import 'notification.dart';

typedef GeofenceEventCb = Future<void> Function(
    gf.GeofenceRegion region, gf.GeofenceStatus status, gf.Location loc);

class GeofenceManager {

  GeofenceManager._();                       // private constructor
  static final GeofenceManager I = GeofenceManager._(); // <— the singleton

  bool _setupDone = false;

  Future<void> initialize({required GeofenceEventCb onEvent}) async {
    if (_setupDone) return;

    gf.Geofencing.instance.setup(
      interval: 5000,            // ms
      accuracy: 100,             // desired accuracy (meters)
      statusChangeDelay: 7000,   // debounce enter/exit
      printsDebugLog: true,
      allowsMockLocation: true,
    );

    // Foreground / Background (process alive)
    gf.Geofencing.instance.addGeofenceStatusChangedListener(onEvent);


    gf.Geofencing.instance.addGeofenceErrorCallbackListener((error, stack) {
      debugPrint('Geofencing error: $error');
    });

    _setupDone = true;
  }

  Future<void> start(Set<gf.GeofenceRegion> regions) async {
    await gf.Geofencing.instance.stop(); // clear previous
    await gf.Geofencing.instance.start(regions: regions);
  }

  Future<void> stop() => gf.Geofencing.instance.stop();
}

/// Runs in a background isolate when app is not in foreground (even killed).
@pragma('vm:entry-point')
Future<void> _geofenceBgHandler(
    gf.GeofenceRegion region, gf.GeofenceStatus status, gf.Location loc,
    ) async {
  // Init plugins in BG isolate
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  await Notifications.init(); // safe to call again

  final data = (region.data as Map?) ?? const {};
  final name = (data['name'] as String?) ?? region.id;

  // Fire your API
  UserPresenceApi.checkInOut(venueId: region.id, type: status == gf.GeofenceStatus.enter ? 1 : 2);
  // Optional local notification
  await Notifications.show(
    status == gf.GeofenceStatus.enter ? 'Welcome to $name' : 'Goodbye from $name',
    status == gf.GeofenceStatus.enter ? 'You entered $name.' : 'You exited $name.',
  );
}