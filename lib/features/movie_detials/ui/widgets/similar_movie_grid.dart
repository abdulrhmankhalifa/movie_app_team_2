import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/features/movie_detials/domain/entity/suggestions.dart';
import 'package:movies_app/features/movie_detials/ui/widgets/card_movie_similar.dart';

import '../../../../core/routes/app_router.dart';

class SimilarMovieGridView extends StatefulWidget {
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
  State<SimilarMovieGridView> createState() => _SimilarMovieGridViewState();
}

class _SimilarMovieGridViewState extends State<SimilarMovieGridView> {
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
            child: Text(
              widget.title,
              style: AppTheme.appTheme.textTheme.titleLarge,
            ),
          ),
          SizedBox(height: heightQuery * 0.017),
          GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: widget.crossAxisCount,
              crossAxisSpacing: widthQuery * 0.037,
              mainAxisSpacing: heightQuery * 0.012,
              childAspectRatio: widget.childAspectRatio,
            ),
            itemCount: widget.moviesSimilar.length,
            itemBuilder: (context, index) {
              return MoviesimilarCard(
                movie: widget.moviesSimilar[index],
                onTap: () {
                  Navigator.push(
                    context,
                    AppRouter.movieDetails(
                      movieDetailsId: widget.moviesSimilar[index].suggestionId,
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
