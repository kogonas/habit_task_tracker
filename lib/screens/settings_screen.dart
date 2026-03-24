import 'package:flutter/material.dart';
import '../services/preferences_service.dart';

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: ListTile(
        title: Text("Dark Mode"),
        trailing: ValueListenableBuilder<bool>(
          valueListenable: PreferencesService.themeNotifier,
          builder: (context, isDark, _) {
            return Switch(
              value: isDark,
              onChanged: (value) {
                PreferencesService.toggleTheme();
              },
            );
          },
        ),
      ),
    );
  }
}
