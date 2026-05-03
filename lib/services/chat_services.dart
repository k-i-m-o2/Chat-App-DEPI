import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/messages.dart';

class ChatServices {
  static const String collectionMessages = 'messages';

  static Future<void> sendMessage(Messages message) async {
    final messageDocRef =
        FirebaseFirestore.instance.collection(collectionMessages).doc();

    message.id = messageDocRef.id;

    await messageDocRef.set(message.toJson());
  }

  static Stream<List<Messages>> getMessages({
  required String currentUserId,
  required String receiverId,
}) {
  return FirebaseFirestore.instance
      .collection(collectionMessages)
      .orderBy("datetime")
      .snapshots()
      .map((snapshot) {

    final allMessages = snapshot.docs
        .map((doc) => Messages.fromJson(doc.data()))
        .toList();

    return allMessages.where((message) {
      return (message.senderId == currentUserId &&
              message.receiverId == receiverId) ||
          (message.senderId == receiverId &&
              message.receiverId == currentUserId);
    }).toList();

  });
}
}