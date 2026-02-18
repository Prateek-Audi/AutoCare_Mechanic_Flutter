import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationChannel {
  static const String CHANNEL_ID = 'com.app.veterinary';
  static const String CHANNEL_NAME = 'Ecommerce App';
  static const String CHANNEL_DESCRIPTION = 'Ecommerce App notifications';

  static Future<void> createNotificationChannel() async {
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      CHANNEL_ID,
      CHANNEL_NAME,
      description: CHANNEL_DESCRIPTION,
      importance: Importance.max,
      ledColor: Colors.red,
      enableLights: true,
      enableVibration: true,
      // priority: Priority.high,
    );
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }
}