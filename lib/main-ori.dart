import 'package:flutter/material.dart';
import 'package:stt_v2/screens/splash_screen.dart';
import 'config/app_theme.dart';

void main() {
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
      home: const SplashScreen(),
    );
  }
}