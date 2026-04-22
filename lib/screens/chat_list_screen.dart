import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/screens/theme_controller.dart';
import '../utils/user_local.dart';
import 'chat_screen.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = FirebaseFirestore.instance;

    return ValueListenableBuilder<bool>(
      valueListenable: ThemeController.isDark,
      builder: (context, isDark, _) {
        return FutureBuilder(
          future: UserLocal.getUserId(),
          builder: (context, snap) {
            if (!snap.hasData) {
              return Scaffold(
                backgroundColor: isDark
                    ? Color(0xFF121212)
                    : Colors.grey.shade100,
                body: Center(child: CircularProgressIndicator()),
              );
            }

            String myId = snap.data.toString();

            return Scaffold(
              backgroundColor: isDark
                  ? Color(0xFF121212)
                  : Colors.grey.shade100,
              appBar: AppBar(
                title: Text("Chats"),
                centerTitle: true,
                elevation: 0,
                backgroundColor: isDark ? Color(0xFF1E1E1E) : Colors.blue,
                foregroundColor: Colors.white,
              ),
              body: StreamBuilder<QuerySnapshot>(
                stream: db
                    .collection('chats')
                    .orderBy('lastUpdated', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Center(child: CircularProgressIndicator());
                  }

                  final chats = snapshot.data!.docs;

                  final myChats = chats.where((doc) {
                    final id = doc.id;
                    return id.contains(myId);
                  }).toList();

                  if (myChats.isEmpty) {
                    return _emptyState(isDark: isDark);
                  }

                  return ListView.separated(
                    padding: EdgeInsets.all(12),
                    itemCount: myChats.length,
                    separatorBuilder: (_, __) => SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final chat = myChats[i];
                      final chatId = chat.id;

                      final parts = chatId.split('_');
                      final otherUser = parts[0] == myId ? parts[1] : parts[0];

                      final lastTime = chat['lastUpdated'] as Timestamp?;

                      return _chatTile(
                        context,
                        chatId,
                        myId,
                        otherUser,
                        lastTime,
                        isDark,
                      );
                    },
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  // 🔹 Chat Tile UI
  Widget _chatTile(
    BuildContext context,
    String chatId,
    String myId,
    String otherUser,
    Timestamp? time,
    bool isDark,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChatScreen(chatId: chatId, userId: myId),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? Color(0xFF1E1E1E) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.blue,
              child: Text(
                otherUser[0],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(width: 12),

            // Name + subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    otherUser,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Tap to chat",
                    style: TextStyle(
                      color: isDark ? Colors.grey : Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            // Time
            if (time != null)
              Text(
                _formatTime(time),
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? Colors.grey : Colors.grey,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 🔹 Empty UI
  Widget _emptyState({required bool isDark}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline,
            size: 80,
            color: isDark ? Colors.grey.shade600 : Colors.grey.shade400,
          ),
          SizedBox(height: 16),
          Text(
            "No chats yet",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.grey.shade400 : Colors.grey,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Start a conversation from Home",
            style: TextStyle(
              color: isDark ? Colors.grey.shade500 : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Format time
  String _formatTime(Timestamp time) {
    final dt = time.toDate();
    return "${dt.hour}:${dt.minute.toString().padLeft(2, '0')}";
  }
}
