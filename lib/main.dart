import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const BlossomFloristApp());
}

class BlossomFloristApp extends StatelessWidget {
  const BlossomFloristApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blossom Florist',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}