import 'package:flutter/material.dart';
import 'package:task_day2/core/resources/app_colors.dart';
import 'package:task_day2/core/resources/app_text_size.dart';

class AppTextStyle {
  AppTextStyle._();

  static const TextStyle darkBlue40 = TextStyle(
    color: AppColors.primaryColor,
    fontSize: AppTextSize.primary40,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle black32 = TextStyle(
    color: AppColors.black32Color,
    fontSize: AppTextSize.black32,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle grey16 = TextStyle(
    color: AppColors.grey7C,
    fontSize: AppTextSize.grey16,
    fontWeight: FontWeight.w400,
  );
  static const TextStyle white16 = TextStyle(
    color: AppColors.whiteColor,
    fontSize: AppTextSize.grey16,
    fontWeight: FontWeight.w400,
  );
}
