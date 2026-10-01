import 'package:flutter/material.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/core/common/widgets/movie_card.dart';

import '../../../../../../core/constants/movies_constants.dart';

class MovieCategorySection extends StatefulWidget {
  final String categoryName;
  final List<MovieEntity> movies;
  final VoidCallback? onSeeMore;

  const MovieCategorySection({
    super.key,
    required this.categoryName,
    required this.movies,
    this.onSeeMore,
  });

  @override
  State<MovieCategorySection> createState() => _MovieCategorySectionState();
}

class _MovieCategorySectionState extends State<MovieCategorySection> {
  @override
  Widget build(BuildContext context) {
    if (widget.movies.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.categoryName,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              InkWell(
                onTap: widget.onSeeMore ?? () {},
                borderRadius: BorderRadius.circular(4),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4.0,
                    horizontal: 2.0,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        MoviesConstants.seeMore,
                        style: TextStyle(
                          color: AppColors.onPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.onPrimary,
                        size: 12,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: widget.movies.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              return MovieCard(
                movie: widget.movies[index],
                onTap: () {
                  Navigator.push(
                    context,
                    AppRouter.movieDetails(
                      movieDetailsId: widget.movies[index].id,
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
