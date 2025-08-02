import 'dart:async';
import 'package:flutter/material.dart';
import 'main.dart'; // بعد Splash

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // بعد  HomePage
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand( // ✅  كلا
        child: Image.asset(
          'assets/images/spacex.jpg', // ✅ امن الـ assets
          fit: BoxFit.cover, //
        ),
      ),
    );
  }
}
