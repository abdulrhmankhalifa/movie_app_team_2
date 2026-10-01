// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/constants/onboarding_constants.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

import '../../../../core/common/widgets/custom_elevated_button.dart';

class OnboardingScreenOne extends StatelessWidget {
  const OnboardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomWidgetOnboarding(
      colorGradient: AppColors.darkBlack,
      image: OnboardingAssets.onboardingImage1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [CustomBottomCardOnboarding()],
      ),
    );
  }
}

class CustomBottomCardOnboarding extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withOpacity(0.45),
            Colors.black.withOpacity(0.85),
            Colors.black,
          ],
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 33),
        child: Column(
          children: [
            Text(
              OnboardingConstants.findYourNext,
              style: AppTheme.appTheme.textTheme.bodyLarge,
            ),
            Text(
              OnboardingConstants.favouriteMovieHere,
              style: AppTheme.appTheme.textTheme.bodyLarge,
            ),
            SizedBox(height: 10),
            Text(
              OnboardingConstants.getAccessToLibrary,
              style: AppTheme.appTheme.textTheme.bodyMedium,
            ),
            SizedBox(height: 20),
            CustomElevatedButton(
              text: OnboardingConstants.exploreNow,
              onPressed: () {
                Navigator.push(context, AppRouter.onboardingScreenTwo);
              },
              textStyle: AppTheme.appTheme.textTheme.displayMedium,
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
