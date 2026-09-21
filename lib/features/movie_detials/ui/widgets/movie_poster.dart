import 'package:flutter/material.dart';

import '../../../../core/assets/onboarding_assets.dart';
import '../../../../core/theme/colors.dart';

class MoviePoster extends StatelessWidget {
  const MoviePoster({super.key});

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;
    return Container(
      height: heightQuery * 0.82,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(OnboardingAssets.onboardingImage1),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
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
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Icon(Icons.arrow_back_ios, color: AppColors.white)],
            ),
          ],
        ),
      ),
    );
  }
}
