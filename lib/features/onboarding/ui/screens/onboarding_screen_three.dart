import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/constants/onboarding_constants.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_bottom_card_widget.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

import '../../../../core/common/widgets/custom_elevated_button.dart';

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
          CustomBottomCardWidget(
            childBody: Column(
              children: [
                Text(
                  OnboardingConstants.exploreAllGenres,
                  style: AppTheme.appTheme.textTheme.titleLarge,
                ),
                SizedBox(height: 10),
                Text(
                  OnboardingConstants.discoverMoviesEveryGenre,
                  textAlign: TextAlign.center,
                  style: AppTheme.appTheme.textTheme.titleMedium,
                ),
                SizedBox(height: 10),
                CustomElevatedButton(
                  text: OnboardingConstants.next,
                  onPressed: () {
                    Navigator.push(context, AppRouter.onboardingScreenFour);
                  },
                  textStyle: AppTheme.appTheme.textTheme.displayMedium,
                ),
                SizedBox(height: 16),
                CustomElevatedButton(
                  text: OnboardingConstants.back,
                  bottomColor: AppColors.primary,
                  borderSide: AppColors.onPrimary,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  textStyle: AppTheme.appTheme.textTheme.displayMedium
                      ?.copyWith(color: AppColors.onPrimary),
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
