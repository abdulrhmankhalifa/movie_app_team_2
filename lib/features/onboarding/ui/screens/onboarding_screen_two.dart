import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/constants/onboarding_constants.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_bottom_card_widget.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

import '../../../../core/common/widgets/custom_elevated_button.dart';

class OnBoardingScreenTwo extends StatelessWidget {
  const OnBoardingScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomWidgetOnboarding(
      colorGradient: AppColors.darkGreen,
      image: OnboardingAssets.onboardingImage2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomBottomCardWidget(
            childBody: Column(
              children: [
                Text(
                  OnboardingConstants.discoverMovies,
                  style: AppTheme.appTheme.textTheme.titleLarge,
                ),
                SizedBox(height: 20),
                Text(
                  OnboardingConstants.exploreVastCollection,
                  style: AppTheme.appTheme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CustomElevatedButton(
                    text: OnboardingConstants.next,
                    onPressed: () {
                      Navigator.push(context, AppRouter.onboardingScreenThree);
                    },
                    textStyle: AppTheme.appTheme.textTheme.displayMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
