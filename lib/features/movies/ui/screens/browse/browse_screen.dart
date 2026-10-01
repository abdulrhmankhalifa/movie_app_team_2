import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/common/widgets/movie_card.dart';
import 'package:movies_app/core/di/di.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/features/movies/domain/usecase/get_movies_usecase.dart';
import 'package:movies_app/features/movies/ui/screens/browse/cubit/browse_state.dart';

import '../../../../../core/constants/movies_constants.dart';
import 'cubit/browse_cubit.dart';

class BrowseScreen extends StatelessWidget {
  final String? genreSelected;
  const BrowseScreen({super.key, this.genreSelected});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BrowseCubit(getIt<GetMoviesUseCase>())..getMovies(),
      child: _BrowseView(genreSelected: genreSelected),
    );
  }
}

class _BrowseView extends StatelessWidget {
  final String? genreSelected;
  const _BrowseView({this.genreSelected});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: BlocBuilder<BrowseCubit, BrowseState>(
          builder: (context, state) {
            if (state is BrowseLoading) {
              return Center(
                child: CircularProgressIndicator(color: colorScheme.onPrimary),
              );
            }

            if (state is BrowseError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelLarge,
                  ),
                ),
              );
            }

            if (state is BrowseSuccess) {
              final genres = state.genres;

              if (genres.isEmpty) {
                return Center(
                  child: Text(
                    MoviesConstants.noGenreAvailable,
                    style: theme.textTheme.labelLarge,
                  ),
                );
              }

              return DefaultTabController(
                initialIndex: genres.indexOf(genreSelected ?? genres.first),
                length: genres.length,
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SizedBox(
                        height: 40,
                        child: TabBar(
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          dividerColor: AppColors.transparent,
                          indicatorSize: TabBarIndicatorSize.tab,
                          labelPadding: const EdgeInsets.symmetric(
                            horizontal: 4,
                          ),
                          indicator: BoxDecoration(
                            color: colorScheme.onPrimary,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: colorScheme.onPrimary,
                              width: 1.5,
                            ),
                          ),
                          labelColor: colorScheme.primary,
                          unselectedLabelColor: colorScheme.onPrimary,
                          labelStyle: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                          unselectedLabelStyle: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                          overlayColor: const WidgetStatePropertyAll(
                            AppColors.transparent,
                          ),
                          tabs: genres
                              .map(
                                (genre) => Tab(
                                  height: 38,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: colorScheme.onPrimary,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Center(child: Text(genre)),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      child: TabBarView(
                        children: genres
                            .map(
                              (genre) => _GenreMoviesGrid(
                                movies: context
                                    .read<BrowseCubit>()
                                    .moviesForGenre(genre),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _GenreMoviesGrid extends StatelessWidget {
  final List<dynamic> movies;

  const _GenreMoviesGrid({required this.movies});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return Center(
        child: Text(
          MoviesConstants.noMovieAvailableInGenre,
          style: Theme.of(context).textTheme.labelLarge,
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      physics: const BouncingScrollPhysics(),
      itemCount: movies.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.66,
      ),
      itemBuilder: (context, index) {
        final MovieEntity movie = movies[index];
        return MovieCard(
          onTap: () async {
            await Navigator.push(
              context,
              AppRouter.movieDetails(movieDetailsId: movie.id),
            );
          },
          movie: movie,
          width: MediaQuery.of(context).size.width * 0.4,
          height: MediaQuery.of(context).size.height * 0.23,
        );
      },
    );
  }
}
