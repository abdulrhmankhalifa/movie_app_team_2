import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/di/di.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/features/movies/ui/screens/home/cubit/home_cubit.dart';
import 'package:movies_app/features/movies/ui/screens/home/cubit/home_state.dart';
import 'package:movies_app/features/movies/ui/screens/home/widget/available_now_section.dart';
import 'package:movies_app/features/movies/ui/screens/home/widget/movie_category_section.dart';
import 'package:movies_app/features/movies/ui/screens/home/widget/watch_now_section.dart';

import '../../../../../core/constants/movies_constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeState();
}

class _HomeState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeCubit>()..getMovies(),
      child: Scaffold(
        backgroundColor: AppColors.darkOpacity,
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.onPrimary),
              );
            } else if (state is HomeError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: AppColors.red,
                        size: 48,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.onPrimary,
                        ),
                        onPressed: () => context.read<HomeCubit>().getMovies(),
                        child: const Text(
                          'Retry',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            } else if (state is HomeSuccess) {
              final movies = state.movies;
              if (movies.isEmpty) {
                return const Center(
                  child: Text(
                    MoviesConstants.noMoviesAvailable,
                    style: TextStyle(color: AppColors.white, fontSize: 16),
                  ),
                );
              }

              // Top movies for Available Now carousel
              final availableNowMovies = movies.take(6).toList();

              // Dynamically extract all movie categories/genres from existing movies data
              final Map<String, List<MovieEntity>> categoryMap = {};
              for (final movie in movies) {
                for (final genre in movie.genres) {
                  final trimmed = genre.trim();
                  if (trimmed.isNotEmpty) {
                    categoryMap.putIfAbsent(trimmed, () => []).add(movie);
                  }
                }
              }

              // Order categories: ensure 'Action' is first if available (matching the design reference)
              final categories = categoryMap.keys.toList();
              if (categories.any(
                (c) => c.toLowerCase() == MoviesConstants.action,
              )) {
                final actionKey = categories.firstWhere(
                  (c) => c.toLowerCase() == MoviesConstants.action,
                );
                categories.remove(actionKey);
                categories.insert(0, actionKey);
              }

              // Fallback if no genres were populated
              if (categories.isEmpty) {
                categories.add(MoviesConstants.allMovies);
                categoryMap[MoviesConstants.allMovies] = movies;
              }

              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AvailableNowSection(movies: availableNowMovies),
                    const SizedBox(height: 24),
                    WatchNowSection(),
                    const SizedBox(height: 16),
                    ...categories.map(
                      (category) => Padding(
                        padding: const EdgeInsets.only(bottom: 24.0),
                        child: MovieCategorySection(
                          onSeeMore: () {
                            Navigator.pushReplacement(
                              context,
                              AppRouter.main(genreSelected: category, index: 2),
                            );
                          },
                          categoryName: category,
                          movies: categoryMap[category]!,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 100,
                    ), // Reserved spacing for Bottom Navigation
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
