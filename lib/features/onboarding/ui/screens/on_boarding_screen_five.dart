import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_elevated_button_onboarding.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

class OnBoardingScreenFive extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomWidgetOnboarding(
      image: OnboardingAssets.onboardingImage5,
      colorGradient: AppColors.darkMaroon,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
              color: AppColors.primary,
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                top: 20,
                left: 8,
                right: 8,
                bottom: 8,
              ),
              child: Column(
                children: [
                  Text(
                    "Rate, Review, and Learn",
                    style: AppTheme.appTheme.textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Share your thoughts on the movies you've watched. Dive deep into film details and help others discover great movies with your reviews.",
                    style: AppTheme.appTheme.textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  CustomElevatedButtonOnboarding(
                    textButton: "Next",
                    onpressed: () {
                      Navigator.push(context, AppRouter.onboardingScreenSix);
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
