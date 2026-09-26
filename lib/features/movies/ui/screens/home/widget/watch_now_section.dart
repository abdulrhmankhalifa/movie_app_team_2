import 'package:flutter/material.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/features/movies/ui/screens/home/widget/movie_card.dart';

class WatchNowSection extends StatelessWidget {
  final List<MovieEntity>? movies;

  const WatchNowSection({super.key, this.movies});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (movies != null && movies!.isNotEmpty) ...[
          const SizedBox(height: 14),
          SizedBox(
            height: 220,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: movies!.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return MovieCard(
                  movie: movies![index],
                  onTap: () => Navigator.push(
                    context,
                    AppRouter.movieDetails(movieDetailsId: movies![index].id),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}
