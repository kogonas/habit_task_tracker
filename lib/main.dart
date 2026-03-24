import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'services/preferences_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initializes app preferences before launching the UI
  await PreferencesService.init();

  // Starts the Flutter application
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

// Root widget that applies theme and loads the initial screen
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: PreferencesService.themeNotifier,
      builder: (context, isDark, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: isDark ? ThemeData.dark() : ThemeData.light(),
          home: SplashScreen(),
        );
      },
    );
  }
}
