import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class Notifications {
  static final FlutterLocalNotificationsPlugin _plugin =
  FlutterLocalNotificationsPlugin();
  static const _channelId = 'geofence_channel';
  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _plugin.initialize(const InitializationSettings(android: android, iOS: ios));

    // Create channel on Android
    if (Platform.isAndroid) {
      const channel = AndroidNotificationChannel(
        _channelId,
        'Meet Here',
        description: 'Venue enter/exit alerts',
        importance: Importance.high,
      );
      await _plugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);
    }

  }

  static Future<void> requestPermissions() async {
    final a = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await a?.requestNotificationsPermission();

    final i = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    await i?.requestPermissions(alert: true, badge: true, sound: true);
  }

  static Future<void> show(String title, String body) async {
    const android = AndroidNotificationDetails(
      _channelId,
      'Meet Here',
      importance: Importance.high,
      priority: Priority.high,
    );
    const ios = DarwinNotificationDetails();
    await _plugin.show(0, title, body,
        const NotificationDetails(android: android, iOS: ios));
  }
}
