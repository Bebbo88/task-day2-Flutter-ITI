import 'package:flutter/material.dart';
import 'package:task_day2/core/resources/app_colors.dart';
import 'package:task_day2/features/splash/splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.whiteColor,
        fontFamily: 'Lato',
      ),
      home: SplashScreen(),
    );
  }
}
