import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/home_assets.dart';

import '../../../../core/assets/onboarding_assets.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';

class MoviePoster extends StatelessWidget {
  const MoviePoster({super.key});

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;
    return Container(
      // height: heightQuery * 0.75,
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
              AppColors.dark60Opacity,
              AppColors.dark80Opacity,
              AppColors.darkOpacity,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.white,
                      size: 40,
                    ),
                    Icon(Icons.bookmark, color: AppColors.white, size: 30),
                  ],
                ),
                SizedBox(height: heightQuery * 0.2),
                Image.asset(HomeAssets.posterPlay),
                SizedBox(height: heightQuery * 0.2),
                Text(
                  'name of movie',
                  style: AppTheme.appTheme.textTheme.titleLarge,
                ),
                SizedBox(height: heightQuery * 0.025),
                Text('year', style: AppTheme.appTheme.textTheme.displaySmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
