import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class UserLocal {
  static Future<String> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    String? id = prefs.getString('userId');

    if (id == null) {
      id = _generateCode();
      await prefs.setString('userId', id);
    }
    return id;
  }

  static String _generateCode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890';
    Random r = Random();
    return String.fromCharCodes(
      Iterable.generate(6, (_) => chars.codeUnitAt(r.nextInt(chars.length))),
    );
  }
}
