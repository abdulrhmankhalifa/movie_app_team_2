import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/features/movie_detials/domain/entity/suggestions.dart';
import 'package:movies_app/features/movie_detials/ui/widgets/card_movie_similar.dart';

class SimilarMovieGridView extends StatelessWidget {
  final String title;
  final List<SuggestionsEntity> moviesSimilar;
  final int crossAxisCount;
  final double childAspectRatio;

  const SimilarMovieGridView({
    super.key,
    required this.title,
    required this.moviesSimilar,
    this.crossAxisCount = 3,
    this.childAspectRatio = 2.5,
  });

  @override
  Widget build(BuildContext context) {
    final widthQuery = MediaQuery.of(context).size.width;
    final heightQuery = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widthQuery * 0.037),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(title, style: AppTheme.appTheme.textTheme.titleLarge),
          ),
          SizedBox(height: heightQuery * 0.017),
          GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: widthQuery * 0.037,
              mainAxisSpacing: heightQuery * 0.012,
              childAspectRatio: childAspectRatio,
            ),
            itemCount: moviesSimilar.length,
            itemBuilder: (context, index) {
              return MoviesimilarCard(movie: moviesSimilar[index]);
            },
          ),
        ],
      ),
    );
  }
}
