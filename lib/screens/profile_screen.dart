import 'package:flutter/material.dart';
import 'package:chat_app/screens/theme_controller.dart';
import '../utils/user_local.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ThemeController.isDark,
      builder: (context, isDark, _) {
        return FutureBuilder(
          future: UserLocal.getUserId(),
          builder: (_, snap) {
            if (!snap.hasData) {
              return Scaffold(
                backgroundColor: isDark
                    ? Color(0xFF121212)
                    : Colors.grey.shade100,
                body: Center(child: CircularProgressIndicator()),
              );
            }

            String userId = snap.data.toString();

            return Scaffold(
              backgroundColor: isDark
                  ? Color(0xFF121212)
                  : Colors.grey.shade100,
              appBar: AppBar(
                title: Text("Profile"),
                centerTitle: true,
                elevation: 0,
                backgroundColor: isDark ? Color(0xFF1E1E1E) : Colors.blue,
                foregroundColor: Colors.white,
              ),
              body: SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    // 🔹 Avatar Section
                    CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.person, size: 55, color: Colors.white),
                    ),

                    SizedBox(height: 16),

                    Text(
                      "User",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),

                    SizedBox(height: 30),

                    // 🔹 Code Card
                    Container(
                      width: double.infinity,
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
                            "Your Chat Code",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            userId,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 3,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Share this with friends",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20),

                    // 🔹 Actions
                    _actionTile(
                      icon: Icons.copy,
                      title: "Copy Code",
                      isDark: isDark,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Code copied (add clipboard later)"),
                          ),
                        );
                      },
                    ),

                    _actionTile(
                      icon: Icons.share,
                      title: "Share Code",
                      isDark: isDark,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Share feature coming soon")),
                        );
                      },
                    ),

                    _actionTile(
                      icon: Icons.refresh,
                      title: "Generate New Code",
                      isDark: isDark,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Regenerate feature later")),
                        );
                      },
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

  // 🔹 Reusable tile
  Widget _actionTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(
          title,
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: isDark ? Colors.grey : Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
