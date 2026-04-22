import 'package:flutter/material.dart';
import 'package:chat_app/screens/theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ThemeController.isDark,
      builder: (context, isDark, _) {
        return Scaffold(
          backgroundColor: isDark ? Color(0xFF121212) : Colors.grey.shade100,
          appBar: AppBar(
            title: Text("Settings"),
            centerTitle: true,
            elevation: 0,
            backgroundColor: isDark ? Color(0xFF1E1E1E) : Colors.blue,
            foregroundColor: Colors.white,
          ),
          body: ListView(
            padding: EdgeInsets.all(16),
            children: [
              // 🔹 Section Title
              _sectionTitle("Preferences", isDark: isDark),

              // 🔹 Dark Mode Card
              _card(
                isDark: isDark,
                child: SwitchListTile(
                  value: isDark,
                  onChanged: (v) => ThemeController.isDark.value = v,
                  title: Text(
                    "Dark Mode",
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  subtitle: Text(
                    "Enable dark theme",
                    style: TextStyle(color: isDark ? Colors.grey : Colors.grey),
                  ),
                  secondary: Icon(Icons.dark_mode, color: Colors.blue),
                ),
              ),

              SizedBox(height: 20),

              // 🔹 Section Title
              _sectionTitle("About", isDark: isDark),

              // 🔹 About Card
              _card(
                isDark: isDark,
                child: ListTile(
                  leading: Icon(Icons.info, color: Colors.blue),
                  title: Text(
                    "About App",
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  subtitle: Text(
                    "Version 1.0.0",
                    style: TextStyle(color: isDark ? Colors.grey : Colors.grey),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: isDark ? Colors.grey : Colors.grey,
                  ),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: "CodeChat",
                      applicationVersion: "1.0.0",
                      applicationLegalese: "© 2026",
                    );
                  },
                ),
              ),

              SizedBox(height: 20),

              // 🔹 Extra (Optional Future)
              _sectionTitle("More", isDark: isDark),

              _card(
                isDark: isDark,
                child: ListTile(
                  leading: Icon(Icons.lock, color: Colors.blue),
                  title: Text(
                    "Privacy",
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  subtitle: Text(
                    "Manage your privacy settings",
                    style: TextStyle(color: isDark ? Colors.grey : Colors.grey),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: isDark ? Colors.grey : Colors.grey,
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Coming soon")));
                  },
                ),
              ),

              _card(
                isDark: isDark,
                child: ListTile(
                  leading: Icon(Icons.help, color: Colors.blue),
                  title: Text(
                    "Help & Support",
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  subtitle: Text(
                    "Get help or contact us",
                    style: TextStyle(color: isDark ? Colors.grey : Colors.grey),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: isDark ? Colors.grey : Colors.grey,
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Coming soon")));
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // 🔹 Section Title Widget
  Widget _sectionTitle(String text, {required bool isDark}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          color: isDark ? Colors.grey.shade400 : Colors.grey,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // 🔹 Card Container
  Widget _card({required Widget child, required bool isDark}) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: child,
    );
  }
}
