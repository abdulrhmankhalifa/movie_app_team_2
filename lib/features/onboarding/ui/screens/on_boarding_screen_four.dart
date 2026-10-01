import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/constants/onboarding_constants.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_bottom_card_widget.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

import '../../../../core/common/widgets/custom_elevated_button.dart';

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
          CustomBottomCardWidget(
            childBody: Column(
              children: [
                Text(
                  OnboardingConstants.createWatchlists,
                  style: AppTheme.appTheme.textTheme.titleLarge,
                ),
                SizedBox(height: 10),
                Text(
                  OnboardingConstants.saveMoviesWatchlist,
                  style: AppTheme.appTheme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                CustomElevatedButton(
                  text: OnboardingConstants.next,
                  onPressed: () {
                    Navigator.push(context, AppRouter.onboardingScreenFive);
                  },
                  textStyle: AppTheme.appTheme.textTheme.displayMedium,
                ),
                SizedBox(height: 16),
                CustomElevatedButton(
                  text: OnboardingConstants.back,
                  borderSide: AppColors.onPrimary,
                  bottomColor: AppColors.primary,
                  onPressed: () {
                    Navigator.pop(context);
                  },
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
