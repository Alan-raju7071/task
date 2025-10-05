import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  String? _name;
  String? _email;
  String? _imageBase64;
  bool _isLoggedIn = false;

  String? get name => _name;
  String? get email => _email;
  String? get imageBase64 => _imageBase64;
  bool get isLoggedIn => _isLoggedIn;

  AuthProvider() {
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString("name");
    _email = prefs.getString("email");
    _imageBase64 = prefs.getString("profileImage");
    _isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
    notifyListeners();
  }

  Future<void> register(String name, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", name);
    await prefs.setString("email", email);
    await prefs.setString("password", password);
    await prefs.setBool("isLoggedIn", false);
    _name = name;
    _email = email;
    _isLoggedIn = false;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final storedEmail = prefs.getString("email");
    final storedPassword = prefs.getString("password");

    if (storedEmail == email && storedPassword == password) {
      await prefs.setBool("isLoggedIn", true);
      _isLoggedIn = true;
      _name = prefs.getString("name");
      _email = prefs.getString("email");
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> setProfileImage(String base64String) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("profileImage", base64String);
    _imageBase64 = base64String;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    _isLoggedIn = false;
    _name = null;
    _email = null;
    _imageBase64 = null;
    notifyListeners();
  }
}
