import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class PreferencesService {
  static late SharedPreferences _prefs;

  // Notifies the app when the theme changes (light or dark mode)
  static ValueNotifier<bool> themeNotifier = ValueNotifier(false);

  // Loads saved theme preference when the app starts
  static Future init() async {
    _prefs = await SharedPreferences.getInstance();
    bool isDark = _prefs.getBool('isDark') ?? false;
    themeNotifier.value = isDark;
  }

  // Toggles between light and dark mode and saves the preference
  static void toggleTheme() {
    themeNotifier.value = !themeNotifier.value;
    _prefs.setBool('isDark', themeNotifier.value);
  }
}