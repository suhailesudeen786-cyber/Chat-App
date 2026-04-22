import 'package:flutter/material.dart';
import 'package:chat_app/screens/theme_controller.dart';
import 'home_screen.dart';
import 'chat_list_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;

  final screens = [
    HomeScreen(),
    ChatListScreen(),
    ProfileScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ThemeController.isDark,
      builder: (context, isDark, _) {
        return Scaffold(
          backgroundColor: isDark ? Color(0xFF121212) : Colors.grey.shade100,

          // 🔹 Screen Stack
          body: IndexedStack(index: index, children: screens),

          // 🔹 Floating Bottom Nav
          bottomNavigationBar: Container(
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: isDark ? Color(0xFF1E1E1E) : Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(Icons.home, "Home", 0, isDark),
                _navItem(Icons.chat_bubble, "Chats", 1, isDark),
                _navItem(Icons.person, "Profile", 2, isDark),
                _navItem(Icons.settings, "Settings", 3, isDark),
              ],
            ),
          ),
        );
      },
    );
  }

  // 🔹 Custom Nav Item
  Widget _navItem(IconData icon, String label, int i, bool isDark) {
    bool isActive = index == i;

    return GestureDetector(
      onTap: () => setState(() => index = i),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.blue.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isActive
                  ? Colors.blue
                  : (isDark ? Colors.grey : Colors.grey),
            ),
            if (isActive) ...[
              SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
