import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class PreferencesService {
  static late SharedPreferences _prefs;
  static ValueNotifier<bool> themeNotifier = ValueNotifier(false);

  static Future init() async {
    _prefs = await SharedPreferences.getInstance();
    bool isDark = _prefs.getBool('isDark') ?? false;
    themeNotifier.value = isDark;
  }

  static void toggleTheme() {
    themeNotifier.value = !themeNotifier.value;
    _prefs.setBool('isDark', themeNotifier.value);
  }
}