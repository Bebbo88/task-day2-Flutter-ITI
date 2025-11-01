import 'package:flutter/material.dart';
import 'package:task_day2/core/resources/app_text_style.dart';
import 'package:task_day2/features/onboarding/welcome_screen.dart';

class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => WelcomeScreen()),
            );
          },
          child: Text("SKIP", style: AppTextStyle.grey16),
        ),
      ],
    );
  }
}
