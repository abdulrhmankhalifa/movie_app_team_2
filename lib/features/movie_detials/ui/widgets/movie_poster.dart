import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/home_assets.dart';
import 'package:movies_app/features/movie_detials/domain/entity/movie_details.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';

class MoviePoster extends StatelessWidget {
  final MovieDetailsEntity movieDetailsEntity;
  final Function() onpressed;
  const MoviePoster({
    super.key,
    required this.movieDetailsEntity,
    required this.onpressed,
  });

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;
    return Container(
      // height: heightQuery * 0.75,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(movieDetailsEntity.image),
          // image: AssetImage(OnboardingAssets.onboardingImage1),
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
                    IconButton(
                      onPressed: onpressed,
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.white,
                        size: 40,
                      ),
                    ),
                    Icon(Icons.bookmark, color: AppColors.white, size: 30),
                  ],
                ),
                SizedBox(height: heightQuery * 0.2),
                Image.asset(HomeAssets.posterPlay),
                SizedBox(height: heightQuery * 0.2),
                Text(
                  '${movieDetailsEntity.title}',
                  style: AppTheme.appTheme.textTheme.titleLarge,
                ),
                SizedBox(height: heightQuery * 0.025),
                Text(
                  '${movieDetailsEntity.year}',
                  style: AppTheme.appTheme.textTheme.displaySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
