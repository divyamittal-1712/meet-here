// import 'package:geofence_service/geofence_service.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// final _geofenceService = GeofenceService.instance.setup(
//   interval: 5000,                 // ms between scans
//   accuracy: 100,                  // meters; smaller = more battery
//   loiteringDelayMs: 15000,        // dwell time
//   statusChangeDelayMs: 1000,      // debounce
//   useActivityRecognition: true,   // reduce false triggers
//   allowMockLocations: true,       // for testing
//   printDevLog: true,
// );
//
// Future<void> startGeofencing() async {
//   // Ask permissions
//   final loc = await Permission.location.request();
//   if (!loc.isGranted) return;
//
//   // Define one or more geofences
//   final geofences = <Geofence>[
//     Geofence(
//       id: 'venue_34',
//       latitude: 28.6139,
//       longitude: 77.2090,
//       radius: [GeofenceRadius(id: 'r100', length: 100)], // meters
//     ),
//     // Add more venues here...
//   ];
//
//   // Listen to events
//   _geofenceService.addGeofenceStatusChangeListener(
//         (Geofence geofence, GeofenceRadius radius, GeofenceStatus status, Location location) {
//       switch (status) {
//         case GeofenceStatus.ENTER:
//         // TODO: e.g., navigate via deep link or show notification
//         // openApp('34'); // your logic
//           break;
//         case GeofenceStatus.DWELL:
//         // stayed inside for loiteringDelayMs
//           break;
//         case GeofenceStatus.EXIT:
//         // left the area
//           break;
//       }
//     },
//   );
//
//   _geofenceService.addLocationChangeListener((location) {
//     // Optional: live GPS updates while service runs
//   });
//
//   _geofenceService.addStreamErrorListener((error) {
//     // Handle plugin errors
//   });
//
//   await _geofenceService.start(geofences: geofences);
// }
//
// Future<void> stopGeofencing() async {
//   await _geofenceService.stop();
// }
