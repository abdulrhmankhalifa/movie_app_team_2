import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_elevated_button_onboarding.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

class OnBoardingScreenFour extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomWidgetOnboarding(
      image: OnboardingAssets.onboardingImage4,
      colorGradient: AppColors.darkPurple,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                top: 20,
                left: 8,
                bottom: 10,
                right: 8,
              ),
              child: Column(
                children: [
                  Text(
                    "Create Watchlists",
                    style: AppTheme.appTheme.textTheme.titleLarge,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.",
                    style: AppTheme.appTheme.textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  CustomElevatedButtonOnboarding(
                    textButton: "Next",
                    onpressed: () {
                      Navigator.push(context, AppRouter.onboardingScreenFive);
                    },
                    textStyle: AppTheme.appTheme.textTheme.titleMedium!
                        .copyWith(fontWeight: FontWeight.w600),
                    colorSide: AppColors.onPrimary,
                  ),
                  SizedBox(height: 16),
                  CustomElevatedButtonOnboarding(
                    textButton: "Back",
                    onpressed: () {
                      Navigator.pop(context);
                    },
                    textStyle: AppTheme.appTheme.textTheme.titleMedium!
                        .copyWith(fontWeight: FontWeight.w600),
                    colorSide: AppColors.onPrimary,
                    backgroundColorButton: AppColors.primary,
                    textColor: AppColors.onPrimary,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
