import 'package:flutter/material.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';

import '../../../../../../core/common/widgets/movie_card.dart';

class WatchNowSection extends StatefulWidget {
  final List<MovieEntity>? movies;

  const WatchNowSection({super.key, this.movies});

  @override
  State<WatchNowSection> createState() => _WatchNowSectionState();
}

class _WatchNowSectionState extends State<WatchNowSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (widget.movies != null && widget.movies!.isNotEmpty) ...[
          const SizedBox(height: 14),
          SizedBox(
            height: 220,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: widget.movies!.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return MovieCard(
                  movie: widget.movies![index],
                  onTap: () {
                    Navigator.push(
                      context,
                      AppRouter.movieDetails(
                        movieDetailsId: widget.movies![index].id,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}
