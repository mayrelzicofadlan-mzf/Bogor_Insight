import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  static const String _loggedInKey = 'is_logged_in';
  static const String _nameKey = 'user_name';
  static const String _emailKey = 'user_email';

  bool _isChecking = true;
  bool _isLoggedIn = false;
  String _userName = 'Wisatawan Bogor';
  String _userEmail = '';

  bool get isChecking => _isChecking;
  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;

  AuthProvider() {
    _loadSession();
  }

  Future<void> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();

    _isLoggedIn = prefs.getBool(_loggedInKey) ?? false;
    _userName = prefs.getString(_nameKey) ?? 'Wisatawan Bogor';
    _userEmail = prefs.getString(_emailKey) ?? '';

    _isChecking = false;
    notifyListeners();
  }

  Future<void> login({
    required String name,
    required String email,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    _isLoggedIn = true;
    _userName = name.trim().isEmpty ? 'Wisatawan Bogor' : name.trim();
    _userEmail = email.trim();

    await prefs.setBool(_loggedInKey, true);
    await prefs.setString(_nameKey, _userName);
    await prefs.setString(_emailKey, _userEmail);

    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_loggedInKey);
    await prefs.remove(_nameKey);
    await prefs.remove(_emailKey);

    _isLoggedIn = false;
    _userName = 'Wisatawan Bogor';
    _userEmail = '';

    notifyListeners();
  }
}
