import 'package:expense_tracker/features/home/pages/home_page.dart';
import 'package:expense_tracker/features/onboarding/pages/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'dart:async';

class BrandedSplashPage extends StatefulWidget {
  final bool isFirstTime;
  const BrandedSplashPage({super.key, required this.isFirstTime});

  @override
  State<BrandedSplashPage> createState() => _BrandedSplashPageState();
}

class _BrandedSplashPageState extends State<BrandedSplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() {
    // Keep the native splash visible for a moment then remove it
    Timer(const Duration(milliseconds: 500), () {
      FlutterNativeSplash.remove();
    });

    // Stay on this branded splash for 2 seconds then navigate
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => widget.isFirstTime
                ? const OnboardingPage()
                : const HomePage(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Matches native splash color
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/logo.png",
              height: 180, // Adjusted size to look "full"
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            const Text(
              'SpendWise',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
