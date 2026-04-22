import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class ChatService {
  final db = FirebaseFirestore.instance;

  String getChatId(String a, String b) {
    return a.compareTo(b) <= 0 ? "${a}_$b" : "${b}_$a";
  }

  Stream<List<Map<String, dynamic>>> getMessages(String chatId) {
    return db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('time', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  Future<void> sendMessage(String chatId, String text, String sender) async {
    debugPrint("Sending to: chats/$chatId/messages");

    await db.collection('chats').doc(chatId).set({
      'lastUpdated': Timestamp.now(),
    }, SetOptions(merge: true));

    await db.collection('chats').doc(chatId).collection('messages').add({
      'text': text,
      'senderId': sender,
      'time': Timestamp.now(),
    });
  }
}
