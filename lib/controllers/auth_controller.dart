import 'package:shared_preferences/shared_preferences.dart';

class AuthController {
  // Key untuk SharedPreferences
  static const String _keyUsername = 'username';
  static const String _keyPassword = 'password';
  static const String _keyIsLoggedIn = 'isLoggedIn';

  // Fungsi Register
  Future<bool> register(String username, String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyUsername, username);
      await prefs.setString(_keyPassword, password);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Fungsi Login
  Future<bool> login(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    String? savedUsername = prefs.getString(_keyUsername);
    String? savedPassword = prefs.getString(_keyPassword);

    if (savedUsername == username && savedPassword == password) {
      await prefs.setBool(_keyIsLoggedIn, true);
      return true;
    }
    return false;
  }

  // Fungsi Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, false);
  }

  // Cek apakah user sedang login (berguna untuk auto-login saat buka app)
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  // Ambil username yang sedang login (untuk ditampilkan di AppBar MainPage)
  Future<String?> getLoggedUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsername);
  }
}
