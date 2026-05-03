import 'package:firebase_messaging/firebase_messaging.dart';

class NotifyServices {

  static final FirebaseMessaging messaging = FirebaseMessaging.instance;

  static Future<void> initNotify() async {

    await messaging.requestPermission();

    final token = await messaging.getToken();

    // ignore: avoid_print
    print("FCM Token: $token");

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {

      // ignore: avoid_print
      print("Title: ${message.notification?.title}");
      // ignore: avoid_print
      print("Body: ${message.notification?.body}");

    });

  }
}