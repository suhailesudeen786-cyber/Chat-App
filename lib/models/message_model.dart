import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String text;
  final String senderId;
  final Timestamp time;

  Message({required this.text, required this.senderId, required this.time});

  factory Message.fromMap(Map<String, dynamic> data) {
    return Message(
      text: data['text'],
      senderId: data['senderId'],
      time: data['time'],
    );
  }
}
