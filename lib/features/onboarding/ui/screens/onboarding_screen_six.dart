import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_bottom_card_widget.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_elevated_button_onboarding.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

class OnBoardingScreenSix extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomWidgetOnboarding(
      image: OnboardingAssets.onboardingImage6,
      colorGradient: AppColors.darkGray,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomBottomCardWidget(
            childBody: Column(
              children: [
                Text(
                  "Start Watching Now",
                  style: AppTheme.appTheme.textTheme.titleLarge,
                ),
                SizedBox(height: 16),
                CustomElevatedButtonOnboarding(
                  textButton: "Finish",
                  onpressed: () {
                    Navigator.pushReplacement(
                      context,
                      AppRouter.onboardingScreenSix,
                    );
                  },
                  textStyle: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  colorSide: AppColors.onPrimary,
                ),
                SizedBox(height: 16),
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
