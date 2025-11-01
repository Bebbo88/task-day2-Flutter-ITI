import 'dart:async';

import 'package:flutter/material.dart';
import 'package:task_day2/core/resources/app_icons.dart';
import 'package:task_day2/core/resources/app_text_style.dart';
import 'package:task_day2/features/onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    _init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppIcons.splash),
            SizedBox(height: 23),
            Text("UpTasker", style: AppTextStyle.darkBlue40),
          ],
        ),
      ),
    );
  }

  void _init() {
    Timer(Duration(seconds: 3), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => OnboardingScreen()),
      );
    });
  }
}
