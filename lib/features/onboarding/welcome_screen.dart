import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task_day2/core/resources/app_colors.dart';
import 'package:task_day2/core/resources/app_icons.dart';
import 'package:task_day2/core/resources/app_text_style.dart';
import 'package:task_day2/features/onboarding/onboarding_screen.dart';
import 'package:task_day2/features/onboarding/wedgit/welcome_footer.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              SizedBox(height: 24),
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OnboardingScreen(),
                      ),
                    );
                  },
                  child: SvgPicture.asset(AppIcons.arrowIcons),
                ),
              ),
              SizedBox(height: 50),
              Text("Welcome to UpTodo", style: AppTextStyle.black32),
              SizedBox(height: 16),
              Text(
                "Please login to your account or create new account to continue",
                style: AppTextStyle.grey16,
                textAlign: TextAlign.center,
              ),
              Spacer(),
              WelcomeFooter(),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
