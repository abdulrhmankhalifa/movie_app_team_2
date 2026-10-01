import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/constants/onboarding_constants.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_bottom_card_widget.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

import '../../../../core/common/widgets/custom_elevated_button.dart';

class OnBoardingScreenFive extends StatelessWidget {
  const OnBoardingScreenFive({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomWidgetOnboarding(
      image: OnboardingAssets.onboardingImage5,
      colorGradient: AppColors.darkMaroon,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomBottomCardWidget(
            childBody: Column(
              children: [
                Text(
                  OnboardingConstants.rateReviewLearn,
                  style: AppTheme.appTheme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  OnboardingConstants.shareMovies,
                  style: AppTheme.appTheme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                CustomElevatedButton(
                  text: OnboardingConstants.next,
                  onPressed: () {
                    Navigator.push(context, AppRouter.onboardingScreenSix);
                  },
                  textStyle: AppTheme.appTheme.textTheme.displayMedium,
                ),
                SizedBox(height: 16),
                CustomElevatedButton(
                  text: OnboardingConstants.back,
                  borderSide: AppColors.onPrimary,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  bottomColor: AppColors.primary,
                  textStyle: AppTheme.appTheme.textTheme.displayMedium
                      ?.copyWith(color: AppColors.onPrimary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
