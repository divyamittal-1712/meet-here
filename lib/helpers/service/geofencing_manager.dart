import 'package:flutter/foundation.dart';
import 'package:geofencing_api/geofencing_api.dart' as gf;

typedef GeofenceEventCb = Future<void> Function(
    gf.GeofenceRegion region, gf.GeofenceStatus status, gf.Location loc);

class GeofenceManager {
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