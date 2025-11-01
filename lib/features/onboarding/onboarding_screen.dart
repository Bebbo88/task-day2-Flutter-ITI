import 'package:flutter/material.dart';
import 'package:task_day2/core/constants/app_ui_constants.dart';
import 'package:task_day2/features/onboarding/wedgit/onboarding_body.dart';
import 'package:task_day2/features/onboarding/wedgit/onboarding_footer.dart';
import 'package:task_day2/features/onboarding/wedgit/onboarding_header.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentPage = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OnboardingHeader(),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (value) {
                    setState(() {
                      currentPage = value;
                    });
                  },
                  itemCount: AppUiConstants.onBoardingData.length,
                  itemBuilder: (context, index) =>
                      OnboardingBody(pageIndex: index),
                ),
              ),
              OnboardingFooter(
                pageIndex: currentPage,
                onNextTap: () {
                  _pageController.animateToPage(
                    currentPage + 1,
                    duration: Duration(seconds: 1),
                    curve: Curves.easeInOut,
                  );
                },

                onBackTap: () {
                  _pageController.animateToPage(
                    currentPage - 1,
                    duration: Duration(seconds: 1),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
