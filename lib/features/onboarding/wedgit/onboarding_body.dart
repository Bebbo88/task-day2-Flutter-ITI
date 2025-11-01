import 'package:flutter/material.dart';
import 'package:task_day2/core/constants/app_ui_constants.dart';
import 'package:task_day2/core/resources/app_colors.dart';
import 'package:task_day2/core/resources/app_text_style.dart';

class OnboardingBody extends StatefulWidget {
  const OnboardingBody({super.key, required this.pageIndex});
  final int pageIndex;

  @override
  State<OnboardingBody> createState() => _OnboardingBodyState();
}

class _OnboardingBodyState extends State<OnboardingBody> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Image.asset(AppUiConstants.onBoardingData[widget.pageIndex].image),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            AppUiConstants.onBoardingData.length,
            (index) => AnimatedContainer(
              margin: EdgeInsets.only(right: 5),
              width: 40,
              height: 10,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: widget.pageIndex == index
                    ? AppColors.black16Color
                    : AppColors.grey7C,
              ),
              duration: Duration(seconds: 1),
              curve: Curves.easeInOut,
            ),
          ),
        ),
        Text(
          AppUiConstants.onBoardingData[widget.pageIndex].title,
          style: AppTextStyle.black32,
        ),
        Text(
          AppUiConstants.onBoardingData[widget.pageIndex].description,
          style: AppTextStyle.grey16,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 100),
      ],
    );
  }
}
