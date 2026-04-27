import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppState extends ChangeNotifier {
  String _user = "";
  bool _isLoggedIn = false;

  Locale _locale = Locale('vi');
  ThemeMode _themeMode = ThemeMode.light;
  String? _avatar;

  String get user => _user;
  bool get isLoggedIn => _isLoggedIn;
  Locale get locale => _locale;
  ThemeMode get themeMode => _themeMode;
  String? get avatar => _avatar;

  AppState() {
    loadUser();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    _user = prefs.getString('user') ?? "";
    _isLoggedIn = _user.isNotEmpty;

    _locale = Locale(prefs.getString('${_user}_lang') ?? 'vi');
    _themeMode =
    (prefs.getBool('${_user}_dark') ?? false)
        ? ThemeMode.dark
        : ThemeMode.light;

    _avatar = prefs.getString('${_user}_avatar');

    notifyListeners();
  }

  Future<void> login(String username) async {
    final prefs = await SharedPreferences.getInstance();
    _user = username;
    _isLoggedIn = true;
    await prefs.setString('user', username);
    await loadUser();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    _isLoggedIn = false;
    _user = "";
    notifyListeners();
  }

  Future<void> changeLang(String lang) async {
    final prefs = await SharedPreferences.getInstance();
    _locale = Locale(lang);
    await prefs.setString('${_user}_lang', lang);
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    _themeMode =
    _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;

    await prefs.setBool('${_user}_dark', _themeMode == ThemeMode.dark);
    notifyListeners();
  }

  Future<void> setAvatar(String path) async {
    final prefs = await SharedPreferences.getInstance();
    _avatar = path;
    await prefs.setString('${_user}_avatar', path);
    notifyListeners();
  }
}