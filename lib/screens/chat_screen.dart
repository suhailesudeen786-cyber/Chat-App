import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat_app/screens/theme_controller.dart';
import '../blocs/chat/chat_bloc.dart';
import '../blocs/chat/chat_event.dart';
import '../blocs/chat/chat_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String userId;

  ChatScreen({required this.chatId, required this.userId});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ChatBloc>().add(LoadChat(widget.chatId));
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ThemeController.isDark,
      builder: (context, isDark, _) {
        return Scaffold(
          backgroundColor: isDark ? Color(0xFF121212) : Colors.grey.shade200,
          appBar: AppBar(
            title: Text("Chat"),
            centerTitle: true,
            elevation: 0,
            backgroundColor: isDark ? Color(0xFF1E1E1E) : Colors.blue,
            foregroundColor: Colors.white,
          ),
          body: Column(
            children: [
              // 💬 Messages
              Expanded(
                child: BlocBuilder<ChatBloc, ChatState>(
                  builder: (context, state) {
                    if (state.messages.isEmpty) {
                      return Center(
                        child: Text(
                          "No messages yet",
                          style: TextStyle(
                            color: isDark ? Colors.grey : Colors.grey,
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      controller: scrollController,
                      padding: EdgeInsets.all(10),
                      reverse: true,
                      itemCount: state.messages.length,
                      itemBuilder: (_, i) {
                        final m = state.messages[i];
                        bool me = m['senderId'] == widget.userId;

                        return _messageBubble(m, me, isDark);
                      },
                    );
                  },
                ),
              ),

              // ✏️ Input
              _inputField(isDark),
            ],
          ),
        );
      },
    );
  }

  // 🔹 Message Bubble
  Widget _messageBubble(Map<String, dynamic> m, bool me, bool isDark) {
    Timestamp? time = m['time'];

    return Align(
      alignment: me ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: me
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 4),
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            constraints: BoxConstraints(maxWidth: 250),
            decoration: BoxDecoration(
              color: me
                  ? Colors.blue
                  : (isDark ? Color(0xFF1E1E1E) : Colors.white),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(me ? 16 : 0),
                bottomRight: Radius.circular(me ? 0 : 16),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              m['text'] ?? '',
              style: TextStyle(
                color: me
                    ? Colors.white
                    : (isDark ? Colors.white : Colors.black87),
                fontSize: 15,
              ),
            ),
          ),

          // 🕒 Time
          if (time != null)
            Padding(
              padding: EdgeInsets.only(bottom: 4, left: 4, right: 4),
              child: Text(
                _formatTime(time),
                style: TextStyle(
                  fontSize: 11,
                  color: isDark ? Colors.grey : Colors.grey,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // 🔹 Input UI
  Widget _inputField(bool isDark) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      color: isDark ? Color(0xFF1E1E1E) : Colors.white,
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: isDark ? Color(0xFF2C2C2C) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(25),
              ),
              child: TextField(
                controller: controller,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: InputDecoration(
                  hintText: "Type a message...",
                  hintStyle: TextStyle(
                    color: isDark ? Colors.grey : Colors.grey,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: Colors.blue,
            child: IconButton(
              icon: Icon(Icons.send, color: Colors.white),
              onPressed: () {
                if (controller.text.trim().isEmpty) return;

                context.read<ChatBloc>().add(
                  SendMsg(widget.chatId, controller.text.trim(), widget.userId),
                );

                controller.clear();

                // Auto scroll
                Future.delayed(Duration(milliseconds: 100), () {
                  scrollController.animateTo(
                    0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                  );
                });
              },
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
