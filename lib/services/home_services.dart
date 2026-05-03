import 'package:chat_depi/models/register_user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeServices {
  static const String userCollection = 'users';

  static Stream<List<RegisterUser>> getAllUsers() {
    final userSnapShot = FirebaseFirestore.instance
    .collection(userCollection)
    .where("id",
     isNotEqualTo: FirebaseAuth.instance.currentUser?.uid)
     .snapshots();
    return userSnapShot.map((snapshot) {
      return snapshot.docs.map((doc) => RegisterUser.fromMap(doc.data())).toList();
    });
  }
}