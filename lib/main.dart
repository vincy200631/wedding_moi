
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const WeddingMoiApp());
}

class WeddingMoiApp extends StatelessWidget {
  const WeddingMoiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wedding Moi',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const SplashScreen(),
    );
  }
}
