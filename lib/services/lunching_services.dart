import 'package:chat_depi/ui/auth_screen.dart';
import 'package:chat_depi/ui/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LunchingScreen extends StatelessWidget {
  const LunchingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {

        if (snapshot.hasData) {
           return HomeScreen(user: snapshot.data!, email: snapshot.data!.email!);
        } 
        
        else {
          return const AuthScreen();
        }
      },
    );
  }
}