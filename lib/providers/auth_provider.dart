import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _phoneNumber;
  String? _token;
  bool _initialized = false;

  bool get isLoggedIn => _isLoggedIn;
  String? get phoneNumber => _phoneNumber;
  bool get initialized => _initialized;

  AuthProvider() {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('auth_isLoggedIn') ?? false;
    _phoneNumber = prefs.getString('auth_phoneNumber');
    _token = prefs.getString('auth_token');
    _initialized = true;
    notifyListeners();
  }

  Future<void> login(String phoneNumber) async {
    _isLoggedIn = true;
    _phoneNumber = phoneNumber;
    _token = 'token_${DateTime.now().millisecondsSinceEpoch}';
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('auth_isLoggedIn', true);
    await prefs.setString('auth_phoneNumber', phoneNumber);
    await prefs.setString('auth_token', _token!);
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _phoneNumber = null;
    _token = null;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_isLoggedIn');
    await prefs.remove('auth_phoneNumber');
    await prefs.remove('auth_token');
  }
}
