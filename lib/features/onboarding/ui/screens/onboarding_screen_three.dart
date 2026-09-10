import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_elevated_button_onboarding.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

class OnBoardingScreenThree extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomWidgetOnboarding(
      colorGradient: AppColors.bloodRed,
      image: OnboardingAssets.onboardingImage3,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.only(top: 20, left: 16, right: 16),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(50),
                topRight: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                Text(
                  "Explore All Genres",
                  style: AppTheme.appTheme.textTheme.titleLarge,
                ),
                SizedBox(height: 10),
                Text(
                  "Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.",
                  textAlign: TextAlign.center,
                  style: AppTheme.appTheme.textTheme.titleMedium,
                ),
                SizedBox(height: 10),
                CustomElevatedButtonOnboarding(
                  textButton: "Next",
                  onpressed: () {
                    Navigator.push(context, AppRouter.onboardingScreenFour);
                  },
                  textStyle: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  colorSide: AppColors.onPrimary,
                ),
                SizedBox(height: 10),
                CustomElevatedButtonOnboarding(
                  textButton: "Back",
                  onpressed: () {
                    Navigator.pop(context);
                  },
                  textStyle: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  colorSide: AppColors.onPrimary,
                  backgroundColorButton: AppColors.primary,
                  textColor: AppColors.onPrimary,
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
