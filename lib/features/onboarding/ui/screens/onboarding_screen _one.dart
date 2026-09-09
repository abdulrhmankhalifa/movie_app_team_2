import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_elevated_button_onboarding.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

class OnboardingScreenOne extends StatelessWidget {
  const OnboardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomWidgetOnboarding(
      colorGradient: AppColors.darkBlack,
      image: OnboardingAssets.onboardingImage1,
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.stretch,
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
              "Find Your Next",
              style: AppTheme.appTheme.textTheme.bodyLarge,
            ),
            Text(
              "Favourite Movie Here",
              style: AppTheme.appTheme.textTheme.bodyLarge,
            ),
            SizedBox(height: 10),
            Text(
              "Get access to a huge library of movies\n to suit all tastes. You will surely like it.",
              style: AppTheme.appTheme.textTheme.bodyMedium,
            ),
            SizedBox(height: 20),

            CustomElevatedButtonOnboarding(
              colorSide: AppColors.onPrimary,
              onpressed: () => Navigator.pushReplacement(
                context,
                AppRouter.onboardingScreenTwo,
              ),
              textButton: "Explore Now",
              textStyle: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
