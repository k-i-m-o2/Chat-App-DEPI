import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'order_details_screen.dart';

class NotificationService {

  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  static Future init(GlobalKey<NavigatorState> navigatorKey) async {

    /// طلب صلاحية الاشعارات
    await _messaging.requestPermission();

    /// لما الرسالة توصل والتطبيق مفتوح
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {

      final title = message.notification?.title ?? "";
      final body = message.notification?.body ?? "";
      final orderId = message.data['orderId'];

      final context = navigatorKey.currentContext;

      if (context != null) {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).size.height - 100,
              left: 10,
              right: 10,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(body),
              ],
            ),
          ),
        );
      }
    });

    /// لما المستخدم يضغط على الاشعار
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {

      final orderId = message.data['orderId'];

      navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (_) => OrderDetailsScreen(orderId: orderId),
        ),
      );
    });

    /// لو التطبيق كان مقفول وفتح بسبب الاشعار
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {

      final orderId = initialMessage.data['orderId'];

      navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (_) => OrderDetailsScreen(orderId: orderId),
        ),
      );
    }
  }
}