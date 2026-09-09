import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/onboarding_assets.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_elevated_button_onboarding.dart';
import 'package:movies_app/features/onboarding/ui/widgets/custom_widget_onboarding.dart';

class OnboardingScreenTwo extends StatelessWidget {
  const OnboardingScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomWidgetOnboarding(
      colorGradient: AppColors.darkGreen,
      image: OnboardingAssets.onboardingImage2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            padding: EdgeInsets.only(top: 35, right: 16, left: 16),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                Text(
                  "Discover Movies",
                  style: AppTheme.appTheme.textTheme.titleLarge,
                ),
                SizedBox(height: 20),
                Text(
                  "Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.",
                  style: AppTheme.appTheme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CustomElevatedButtonOnboarding(
                    textButton: "Next",
                    onpressed: () {
                      Navigator.push(context, AppRouter.onboardingScreenThree);
                    },
                    textStyle: AppTheme.appTheme.textTheme.titleMedium!
                        .copyWith(fontWeight: FontWeight.w600),
                    colorSide: AppColors.onPrimary,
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
//     CustomWidgetOnboarding(
//       image: OnboardingAssets.onboardingImage2,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           Container(
//             padding: EdgeInsets.only(top: 35, right: 16, left: 16),
//             decoration: BoxDecoration(
//               color: AppColors.primary,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(40),
//                 topRight: Radius.circular(40),
//               ),
//             ),
//             child: Column(
//               children: [
//                 Text(
//                   "Discover Movies",
//                   style: AppTheme.appTheme.textTheme.titleLarge,
//                 ),
//                 SizedBox(height: 20),
//                 Text(
//                   "Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.",
//                   style: AppTheme.appTheme.textTheme.titleMedium,
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 10),
//                 Padding(
//                   padding: const EdgeInsets.only(bottom: 10),
//                   child: CustomElevatedButtonOnboarding(
//                     textButton: "Next",
//                     onpressed: () {
//                       Navigator.push(context, AppRouter.onboardingScreenThree);
//                     },
//                     textStyle: AppTheme.appTheme.textTheme.titleMedium!
//                         .copyWith(fontWeight: FontWeight.w600),
//                     colorSide: AppColors.onPrimary,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
