import 'package:flutter/material.dart';
import 'package:movies_app/features/movie_detials/ui/widgets/movie_poster.dart';

import '../../../core/assets/home_assets.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/colors.dart';
import '../../common/widgets/custom_elevated_button.dart';

class MovieDetailsScreen extends StatelessWidget {
  const MovieDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            MoviePoster(),
            CustomElevatedButton(
              onPressed: () {},
              bottomColor: AppColors.red,
              text: 'Watch',
              textColor: AppColors.white,
              textStyle: AppTheme.appTheme.textTheme.displaySmall!.copyWith(
                color: AppColors.white,
              ),
            ),
            SizedBox(height: heightQuery * 0.017),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: widthQuery * 0.037),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildDataContainer(
                    HomeAssets.likeIcon,
                    'Likes',
                    widthQuery,
                    heightQuery,
                  ),
                  SizedBox(width: widthQuery * 0.017),
                  buildDataContainer(
                    HomeAssets.watchIcon,
                    'Time',
                    widthQuery,
                    heightQuery,
                  ),
                  SizedBox(width: widthQuery * 0.017),
                  buildDataContainer(
                    HomeAssets.starIcon,
                    'Rate',
                    widthQuery,
                    heightQuery,
                  ),
                ],
              ),
            ),
            SizedBox(height: heightQuery * 0.017),
            buildSummaryWidget(widthQuery),
            SizedBox(height: heightQuery * 0.017),
            buildGenresWidget(widthQuery, heightQuery),
            SizedBox(height: heightQuery * 0.062),
          ],
        ),
      ),
    );
  }

  Widget buildDataContainer(
    String icon,
    String text,
    double widthQuery,
    double heightQuery,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: widthQuery * 0.05,
        vertical: heightQuery * 0.012,
      ),
      decoration: BoxDecoration(
        color: AppColors.gray,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(icon),
          SizedBox(width: widthQuery * 0.017),
          Text(
            text,
            style: AppTheme.appTheme.textTheme.displaySmall!.copyWith(
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSummaryWidget(double widthQuery) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widthQuery * 0.037),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Summary',
              style: AppTheme.appTheme.textTheme.titleLarge,
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Describe the movie here',
              style: AppTheme.appTheme.textTheme.labelLarge,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildGenresWidget(double widthQuery, double heightQuery) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widthQuery * 0.037),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Genres',
              style: AppTheme.appTheme.textTheme.titleLarge,
            ),
          ),
          SizedBox(height: heightQuery * 0.017),
          GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: widthQuery * 0.037,
              mainAxisSpacing: heightQuery * 0.012,
              childAspectRatio: 2.5,
            ),
            itemCount: 5,
            itemBuilder: (context, index) {
              return buildGenreContainer(widthQuery, heightQuery);
            },
          ),
        ],
      ),
    );
  }

  Widget buildGenreContainer(double widthQuery, double heightQuery) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.gray,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text('Comedy', style: AppTheme.appTheme.textTheme.labelLarge),
      ),
    );
  }
}
