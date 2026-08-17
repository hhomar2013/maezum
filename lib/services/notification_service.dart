import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../shared/network/locale/cash_helper.dart';

class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  // =========================
  // init
  // =========================
  static Future<void> init() async {
    await _messaging.requestPermission();

    await _saveToken();

    _listenTokenRefresh();

    _foregroundHandler();

    _backgroundHandler();

    _terminatedHandler();
  }

  static Future<void> _saveToken() async {
    String? token = await _messaging.getToken();

    print("FCM Token => $token");

    if (token != null) {
      await CacheHelper.saveData(key: 'fcm_token', value: token);
    }
  }

  static void _listenTokenRefresh() {
    _messaging.onTokenRefresh.listen((newToken) async {
      print("Token Refreshed => $newToken");

      await CacheHelper.saveData(key: 'fcm_token', value: newToken);
    });
  }

  static void _foregroundHandler() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Foreground Notification: ${message.notification?.title}");

      _showLocalNotification(message);
    });
  }

  static void _backgroundHandler() {
    FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundHandler);
  }

  static void _terminatedHandler() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("Opened from notification");
    });
  }

  static void _showLocalNotification(RemoteMessage message) {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'high_importance_channel', // id
      'High Importance Notifications', // title
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails details = NotificationDetails(android: androidDetails);

  }
}

Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("Background Notification: ${message.notification?.title}");
}
