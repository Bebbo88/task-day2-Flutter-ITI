import 'package:task_day2/core/resources/app_icons.dart';
import 'package:task_day2/features/onboarding/ui_model/onboarding_data.dart';

class AppUiConstants {
  AppUiConstants._();

  static final List<OnBoardingData> onBoardingData = [
    OnBoardingData(
      "Manage your tasks",
      "You can easily manage all of your daily tasks in DoMe for free",
      AppIcons.onBoarding1,
    ),

    OnBoardingData(
      "Create daily routine",
      "In Uptodo  you can create your personalized routine to stay productive",
      AppIcons.onBoarding2,
    ),
    OnBoardingData(
      "Orgonaize your tasks",
      "You can organize your daily tasks by adding your tasks into separate categories",
      AppIcons.onBoarding3,
    ),
  ];
}
