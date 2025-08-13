import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
// import 'screens/main_screen.dart';
import 'config/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /* 1️⃣  If you already have a real token, load it here
     2️⃣  For now we just fake an “always logged-in” session   */
  // await ApiService.loadApiKey(); // ← use later

  runApp(const stt_v2());
}

class stt_v2 extends StatelessWidget {
  const stt_v2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'University App',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(), // splash -> MainScreen
    );
  }
}