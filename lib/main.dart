import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const AyidoApp());
}

class AyidoApp extends StatelessWidget {
  const AyidoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AYIDO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A35E8),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
