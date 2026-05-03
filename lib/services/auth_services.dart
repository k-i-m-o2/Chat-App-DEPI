import 'package:chat_depi/models/register_user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthServices {

  static const String userCollection = 'users';

  // تسجيل الدخول
  static Future<void> signIn({
    required String email,
    required String password,
    required BuildContext context
  }) async {

    try {

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

    } on FirebaseAuthException catch (e) {

      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message ?? 'Login Failed'),
        ),
      );

    }

  }

  // إنشاء حساب جديد
  static Future<void> signUp({
    required String email,
    required String password,
    required BuildContext context
  }) async {

    try {

      // إنشاء المستخدم في FirebaseAuth
      UserCredential credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // المستخدم الجديد
      final user = credential.user!;

      // حفظ المستخدم في Firestore
      await saveNewUser(
        RegisterUser(
          id: user.uid,
          email: user.email!,
        ),
      );

    } on FirebaseAuthException catch (e) {

      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message ?? 'Register Failed'),
        ),
      );

    }

  }

  // تسجيل الخروج
  static Future<void> signOut() async {

    await FirebaseAuth.instance.signOut();

  }

  // حفظ المستخدم في Firestore
  static Future<void> saveNewUser(RegisterUser user) async {

    await FirebaseFirestore.instance
        .collection(userCollection)
        .doc(user.id)
        .set({
      "id": user.id,
      "email": user.email,
      "createdAt": FieldValue.serverTimestamp(),
    });

  }

}