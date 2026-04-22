import 'package:flutter/material.dart';
import 'package:chat_app/screens/theme_controller.dart';
import '../services/chat_service.dart';
import '../utils/user_local.dart';
import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                title: Text("CodeChat"),
                centerTitle: true,
                elevation: 0,
                backgroundColor: isDark ? Color(0xFF1E1E1E) : Colors.blue,
                foregroundColor: Colors.white,
              ),
              body: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 🔹 Your Code Card
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue, Colors.blueAccent],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Your Code",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            myId,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 3,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Share this code with friends",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 40),

                    // 🔹 Input Label
                    Text(
                      "Enter Friend Code",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),

                    SizedBox(height: 12),

                    // 🔹 Input Field
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: isDark ? Color(0xFF1E1E1E) : Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: controller,
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                        ),
                        textCapitalization: TextCapitalization.characters,
                        decoration: InputDecoration(
                          hintText: "Enter code (e.g. A1B2C3)",
                          hintStyle: TextStyle(
                            color: isDark ? Colors.grey : Colors.grey,
                          ),
                          border: InputBorder.none,
                          icon: Icon(
                            Icons.person,
                            color: isDark ? Colors.grey : Colors.grey,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    // 🔹 Button
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text("Start Chat", style: TextStyle(fontSize: 16)),
                      onPressed: () {
                        String code = controller.text.trim().toUpperCase();

                        if (code.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter a valid code")),
                          );
                          return;
                        }

                        String chatId = ChatService().getChatId(
                          myId.trim(),
                          code,
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ChatScreen(chatId: chatId, userId: myId),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 20),

                    // 🔹 Tip Text
                    Center(
                      child: Text(
                        "Tip: Both users must enter each other's code",
                        style: TextStyle(
                          color: isDark ? Colors.grey : Colors.grey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
