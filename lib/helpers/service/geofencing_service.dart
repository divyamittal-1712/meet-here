// import 'dart:async';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:geofencing_api/geofencing_api.dart' as gf;
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
//
// /// Simple local notifications helper
// class _Notifications {
//   static final FlutterLocalNotificationsPlugin _plugin =
//   FlutterLocalNotificationsPlugin();
//
//   static Future<void> init() async {
//     const android = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const ios = DarwinInitializationSettings();
//     await _plugin.initialize(
//       const InitializationSettings(android: android, iOS: ios),
//     );
//   }
//
//   static Future<void> requestPermissions() async {
//     final androidImpl = _plugin.resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>();
//     await androidImpl?.requestNotificationsPermission();
//
//     final iosImpl =
//     _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
//     await iosImpl?.requestPermissions(alert: true, badge: true, sound: true);
//   }
//
//   static Future<void> show(String title, String body) async {
//     const android = AndroidNotificationDetails(
//       'geofence_channel',
//       'Geofence Alerts',
//       importance: Importance.high,
//       priority: Priority.high,
//     );
//     const ios = DarwinNotificationDetails();
//     await _plugin.show(0, title, body,
//         const NotificationDetails(android: android, iOS: ios));
//   }
// }
//
// class Venue {
//   final String id;
//   final String name;
//   final double lat;
//   final double lng;
//   final double fenceRadius; // meters
//   const Venue(this.id, this.name, this.lat, this.lng, this.fenceRadius);
// }
//
// // You are here (Gurugram)
// const LatLng kMyTestPos = LatLng(28.4607473, 77.0541583);
//
// // Test venues near you so ENTER fires immediately
// const _venues = <Venue>[
//   Venue('v1', 'Venue North', 28.461650, 77.054160, 150),
//   Venue('v2', 'Venue SE', 28.459900, 77.055200, 160),
//   Venue('v3', 'Venue West', 28.460300, 77.052800, 120),
//   Venue('v4', 'Venue North-E', 28.462200, 77.056100, 180),
//   Venue('test', 'My Test Venue', 28.460750, 77.054160, 150),
// ];
//
// class VenueMapScreen extends StatefulWidget {
//   const VenueMapScreen({super.key});
//   @override
//   State<VenueMapScreen> createState() => _VenueMapScreenState();
// }
//
// class _VenueMapScreenState extends State<VenueMapScreen> {
//   final _geofence = GeofenceManager();
//   final Completer<GoogleMapController> _mapCtrl = Completer();
//
//   LatLng? _myPos;
//   double _uiRadiusMiles = 5; // slider in miles
//   double get _uiRadiusMeters => _uiRadiusMiles * 1609.34;
//
//   Set<Marker> _markers = {};
//   Set<Circle> _circles = {};
//   List<Venue> _visibleVenues = [];
//
//   // Foreground watcher to detect crossings instantly while app is open
//   StreamSubscription<Position>? _posSub;
//   final Map<String, bool> _inside = {}; // last inside/outside state per venue
//
//   @override
//   void initState() {
//     super.initState();
//     _initFlow();
//   }
//
//   Future<void> _initFlow() async {
//     await _Notifications.init();
//     await _Notifications.requestPermissions();
//     await _ensurePermissions();
//
//     await _geofence.initialize();       // plugin setup + listeners
//     await _loadLocationAndMap();        // sets _myPos
//     _applyRadiusFilter();               // fills _visibleVenues
//
//     await _geofence.setRegions(_visibleVenues); // start bg geofencing
//     await _checkImmediateEntry();               // fire if already inside
//     _startForegroundEntryWatcher();             // instant ENTER/EXIT while app open
//   }
//
//   Future<void> _loadLocationAndMap() async {
//     // Use fixed test position; switch to Geolocator below for real device
//     // final pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
//     // _myPos = LatLng(pos.latitude, pos.longitude);
//     _myPos = kMyTestPos;
//
//     _markers = {
//       Marker(
//         markerId: const MarkerId('me'),
//         position: _myPos!,
//         infoWindow: const InfoWindow(title: 'You are here'),
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRose),
//       ),
//     };
//
//     _circles = {
//       Circle(
//         circleId: const CircleId('radius'),
//         center: _myPos!,
//         radius: _uiRadiusMeters,
//         strokeWidth: 2,
//         fillColor: const Color(0x443A86FF),
//         strokeColor: const Color(0xFF3A86FF),
//       )
//     };
//
//     setState(() {});
//     final ctrl = await _mapCtrl.future;
//     await ctrl.animateCamera(CameraUpdate.newLatLngZoom(_myPos!, 15));
//   }
//
//   Future<void> _ensurePermissions() async {
//     final enabled = await Geolocator.isLocationServiceEnabled();
//     if (!enabled) {
//       // TODO: prompt user to enable location services
//     }
//     LocationPermission p = await Geolocator.checkPermission();
//     if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
//     if (p == LocationPermission.deniedForever) {
//       // TODO: open app settings
//     }
//     // Android 10+: if you need background geofence events, ensure "Allow all the time".
//   }
//
//   void _applyRadiusFilter() {
//     if (_myPos == null) return;
//     _visibleVenues = _venues.where((v) {
//       final d = Geolocator.distanceBetween(
//           _myPos!.latitude, _myPos!.longitude, v.lat, v.lng);
//       return d <= _uiRadiusMeters;
//     }).toList();
//
//     final venueMarkers = _visibleVenues.map((v) => Marker(
//       markerId: MarkerId(v.id),
//       position: LatLng(v.lat, v.lng),
//       infoWindow: InfoWindow(title: v.name),
//     ));
//
//     _markers = {
//       Marker(
//         markerId: const MarkerId('me'),
//         position: _myPos!,
//         infoWindow: const InfoWindow(title: 'You are here'),
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRose),
//       ),
//       ...venueMarkers,
//     };
//
//     _circles = {
//       Circle(
//         circleId: const CircleId('radius'),
//         center: _myPos!,
//         radius: _uiRadiusMeters,
//         strokeWidth: 2,
//         fillColor: const Color(0x443A86FF),
//         strokeColor: const Color(0xFF3A86FF),
//       )
//     };
//
//     setState(() {});
//   }
//
//   // ---------- Foreground instant detection ----------
//   void _startForegroundEntryWatcher() {
//     _posSub?.cancel();
//     const settings = LocationSettings(
//       accuracy: LocationAccuracy.high,
//       distanceFilter: 15, // meters
//     );
//     _posSub =
//         Geolocator.getPositionStream(locationSettings: settings).listen((pos) async {
//           _myPos = LatLng(pos.latitude, pos.longitude);
//           await _checkImmediateEntry();
//         });
//   }
//
//   bool _isInsideVenue(Venue v, LatLng p) {
//     final d = Geolocator.distanceBetween(p.latitude, p.longitude, v.lat, v.lng);
//     return d <= v.fenceRadius;
//   }
//
//   Future<void> _checkImmediateEntry() async {
//     if (_myPos == null || _visibleVenues.isEmpty) return;
//     for (final v in _visibleVenues) {
//       final d = Geolocator.distanceBetween(_myPos!.latitude, _myPos!.longitude, v.lat, v.lng);
//       final inside = d <= v.fenceRadius;
//       if (!inside) continue;
//
//       // ✅ only once per registration (shares the same set via GeofenceManager)
//       final first = _geofence.markEnterIfFirst(v.id);
//       if (first) {
//         await _Notifications.show('Welcome to ${v.name}', 'You entered ${v.name}.');
//       }
//     }
//     // for (final v in _visibleVenues) {
//     //   final inside = _isInsideVenue(v, _myPos!);
//     //   final wasInside = _inside[v.id] ?? false;
//     //
//     //   if (inside && !wasInside) {
//     //     _inside[v.id] = true;
//     //     await _Notifications.show('Welcome to ${v.name}', 'You entered ${v.name}.');
//     //   } else if (!inside && wasInside) {
//     //     _inside[v.id] = false;
//     //     await _Notifications.show('Goodbye from ${v.name}', 'You exited ${v.name}.');
//     //   }
//     // }
//   }
//
//   @override
//   void dispose() {
//     _posSub?.cancel();
//     _geofence.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _myPos == null
//           ? const Center(child: CircularProgressIndicator())
//           : Stack(
//         children: [
//           GoogleMap(
//             initialCameraPosition: CameraPosition(target: _myPos!, zoom: 15),
//             myLocationEnabled: true,
//             myLocationButtonEnabled: false,
//             markers: _markers,
//             circles: _circles,
//             onMapCreated: (c) => _mapCtrl.complete(c),
//           ),
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: _TopBar(visibleCount: _visibleVenues.length),
//             ),
//           ),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Container(
//               padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 12,
//                       offset: const Offset(0, -3))
//                 ],
//                 borderRadius:
//                 const BorderRadius.vertical(top: Radius.circular(20)),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Row(
//                     children: [
//                       const Text('Radius'),
//                       Expanded(
//                         child: Slider(
//                           value: _uiRadiusMiles,
//                           min: 1,
//                           max: 10,
//                           divisions: 9,
//                           label: '${_uiRadiusMiles.toStringAsFixed(0)} mi',
//                           onChanged: (v) {
//                             setState(() => _uiRadiusMiles = v);
//                             _applyRadiusFilter();
//                           },
//                           onChangeEnd: (_) async {
//                             await _geofence.setRegions(_visibleVenues);
//                             await _checkImmediateEntry();
//                           },
//                         ),
//                       ),
//                       Text('${_visibleVenues.length} venues'),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _TopBar extends StatelessWidget {
//   final int visibleCount;
//   const _TopBar({required this.visibleCount});
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 3,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//         child: Row(
//           children: [
//             const Icon(Icons.place_outlined),
//             const SizedBox(width: 8),
//             const Expanded(
//               child: Text('Select location / enter manually',
//                   style: TextStyle(fontWeight: FontWeight.w600)),
//             ),
//             Container(
//               padding:
//               const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//               decoration: BoxDecoration(
//                 color: Colors.black.withOpacity(.06),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Text('$visibleCount found'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// Geofencing wrapper using geofencing_api
// class GeofenceManager {
//   Set<gf.GeofenceRegion> _active = {};
//   // NEW: keep track of venues we've already shown ENTER for (per radius registration)
//   final Set<String> _enteredOnce = {};
// // Allow the UI to reuse the same dedupe for its immediate check
//   bool markEnterIfFirst(String venueId) => _enteredOnce.add(venueId);
//   Future<void> initialize() async {
//     gf.Geofencing.instance.setup(
//       interval: 5000,          // ms
//       accuracy: 100,           // meters
//       statusChangeDelay: 8000, // debounce ENTER/EXIT
//       allowsMockLocation: true,
//       printsDebugLog: true,
//     );
//
//     gf.Geofencing.instance.addGeofenceStatusChangedListener(
//           (gf.GeofenceRegion region, gf.GeofenceStatus status, gf.Location loc) async {
//         final dataMap = region.data as Map<String, dynamic>?;
//         final name   = dataMap?['name'] as String? ?? region.id;
//         final enter  = dataMap?['enterMsg'] as String? ?? 'You entered $name.';
//         final exit   = dataMap?['exitMsg']  as String? ?? 'You exited $name.';
//
//         switch (status) {
//           case gf.GeofenceStatus.enter:
//             if (!markEnterIfFirst(region.id)) return;
//             await _Notifications.show('Welcome to $name', enter);
//             break;
//           case gf.GeofenceStatus.exit:
//             await _Notifications.show('Goodbye from $name', exit);
//             break;
//           case gf.GeofenceStatus.dwell:
//           // Optional dwell message after loiteringDelay
//             break;
//           default:
//             break;
//         }
//       },
//     );
//
//     gf.Geofencing.instance.addGeofenceErrorCallbackListener((error, stack) {
//       debugPrint('Geofencing error: $error');
//     });
//   }
//
//   Future<void> setRegions(List<Venue> venues) async {
//     final next = venues.map((v) {
//       return gf.GeofenceRegion.circular(
//         id: v.id,
//         center: gf.LatLng(v.lat, v.lng),
//         radius: v.fenceRadius, // int is safer
//         loiteringDelay: 300000,        // 5 min dwell (optional)
//         data: {
//           'name': v.name,
//           'venueId': v.id,
//           'enterMsg': 'Welcome to ${v.name}',
//           'exitMsg':  'Goodbye from ${v.name}',
//         },
//       );
//     }).toSet();
//
//     _active = next;
//     _enteredOnce.clear();
//     await gf.Geofencing.instance.stop();
//     await gf.Geofencing.instance.start(regions: _active);
//
//     debugPrint('Geofencing started with ${_active.length} regions: '
//         '${_active.map((r) => r.id).toList()}');
//   }
//
//   Future<void> dispose() async {
//     await gf.Geofencing.instance.stop();
//     _active.clear();
//     _enteredOnce.clear();
//   }
// }