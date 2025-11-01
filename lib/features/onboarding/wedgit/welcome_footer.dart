import 'package:flutter/material.dart';
import 'package:task_day2/core/resources/app_colors.dart';

class WelcomeFooter extends StatelessWidget {
  const WelcomeFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {},
          child: Container(
            alignment: Alignment.center,
            child: Text("LOGIN", style: TextStyle(color: AppColors.whiteColor)),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(5),
            ),
            padding: EdgeInsets.symmetric(vertical: 12),
          ),
        ),
        SizedBox(height: 20),
        GestureDetector(
          onTap: () {},
          child: Container(
            alignment: Alignment.center,
            child: Text(
              "CREATE ACCOUNT",
              style: TextStyle(color: AppColors.primaryColor),
            ),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              border: Border.all(color: AppColors.primaryColor, width: 1),
              borderRadius: BorderRadius.circular(5),
            ),
            padding: EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ],
    );
  }
}
