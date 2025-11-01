import 'package:flutter/material.dart';
import 'package:task_day2/core/constants/app_ui_constants.dart';
import 'package:task_day2/core/resources/app_colors.dart';
import 'package:task_day2/core/resources/app_text_style.dart';
import 'package:task_day2/features/onboarding/welcome_screen.dart';

class OnboardingFooter extends StatefulWidget {
  const OnboardingFooter({
    super.key,
    required this.pageIndex,
    required this.onNextTap,
    required this.onBackTap,
  });

  final int pageIndex;
  final VoidCallback onNextTap;
  final VoidCallback onBackTap;

  @override
  State<OnboardingFooter> createState() => _OnboardingFooterState();
}

class _OnboardingFooterState extends State<OnboardingFooter> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 50),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Visibility(
            visible: widget.pageIndex != 0,
            maintainState: true,
            maintainSize: true,
            maintainAnimation: true,
            child: GestureDetector(
              child: Text("BACK", style: AppTextStyle.grey16),
              onTap: widget.onBackTap,
            ),
          ),
          GestureDetector(
            onTap: () {
              if (widget.pageIndex ==
                  AppUiConstants.onBoardingData.length - 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => WelcomeScreen()),
                );
              } else {
                widget.onNextTap();
              }
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),

                color: AppColors.primaryColor,
              ),
              child: Text(
                widget.pageIndex == AppUiConstants.onBoardingData.length - 1
                    ? "GET STARTED"
                    : "Next",
                style: AppTextStyle.white16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
