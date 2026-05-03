import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {

  @override
  void initState() {
    super.initState();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {

      print("Title: ${message.notification?.title}");
      print("Body: ${message.notification?.body}");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "${message.notification?.title}\n${message.notification?.body}",
          ),
        ),
      );

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: const Center(child: Text("Orders Screen")),
    );
  }
}