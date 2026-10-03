import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/common/utils/time_formater.dart';
import 'package:movies_app/core/di/di.dart';
import 'package:movies_app/features/movie_detials/domain/entity/suggestions.dart';
import 'package:movies_app/features/movie_detials/ui/cubit/cubit/movie_details_cubit.dart';
import 'package:movies_app/features/movie_detials/ui/widgets/get_movie_url.dart';
import 'package:movies_app/features/movie_detials/ui/widgets/movie_poster.dart';
import 'package:movies_app/features/movie_detials/ui/widgets/similar_movie_grid.dart';

import '../../../core/assets/home_assets.dart';
import '../../../core/common/widgets/custom_elevated_button.dart';
import '../../../core/constants/movie_details_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/colors.dart';
import '../../authentication/domain/entity/user_model.dart';
import '../../movies/domain/entity/movie.dart';
import '../../movies/domain/usecase/save_movie_history_usecase.dart';

class MovieDetailsScreen extends StatefulWidget {
  const MovieDetailsScreen({super.key, required this.movieDetailsId});
  final int movieDetailsId;

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  List<SuggestionsEntity> _suggestions = [];
  bool _isSuggestionsLoading = false;

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) => getIt<MovieDetailsCubit>()
        ..getMovieDetails(movieDetailsId: widget.movieDetailsId)
        ..getSuggetionMovies(movieID: widget.movieDetailsId),
      child: Scaffold(
        body: BlocConsumer<MovieDetailsCubit, MovieDetailsState>(
          listener: (context, state) {
            if (state is MovieSuggetionsLoading) {
              setState(() => _isSuggestionsLoading = true);
            } else if (state is MovieSuggetionsSucess) {
              setState(() {
                _suggestions = state.suggestionsEntity;
                _isSuggestionsLoading = false;
              });
            } else if (state is MovieSuggetionFailure) {
              setState(() => _isSuggestionsLoading = false);
            }
          },
          buildWhen: (previous, current) =>
              current is MovieDetailsLoading ||
              current is MovieDetailsFailure ||
              current is MovieDetailsSuccess,
          builder: (context, state) {
            if (state is MovieDetailsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.onPrimary),
              );
            } else if (state is MovieDetailsFailure) {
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
                        state.messageError,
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
                        onPressed: () =>
                            context.read<MovieDetailsCubit>().getMovieDetails(
                              movieDetailsId: widget.movieDetailsId,
                            ),
                        child: const Text(
                          MovieDetailsConstants.retry,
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
            } else if (state is MovieDetailsSuccess) {
              final SaveMovieHistoryUsecase saveMovieHistoryUsecase = getIt();

              saveMovieHistoryUsecase(
                MovieEntity(
                  id: widget.movieDetailsId,
                  title: state.movieDetailsEntity.title,
                  rating: state.movieDetailsEntity.rating.toDouble(),
                  year: state.movieDetailsEntity.year,
                  genres: state.movieDetailsEntity.genres,
                  backgroundImage: state.movieDetailsEntity.image,
                  largeCoverImage: state.movieDetailsEntity.image,
                ),
                UserModel.user.id,
              );

              return SingleChildScrollView(
                child: Column(
                  children: [
                    MoviePoster(
                      movieId: widget.movieDetailsId,
                      movieDetailsEntity: state.movieDetailsEntity,
                      onpressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    CustomElevatedButton(
                      onPressed: () {
                        openMovieUrl(state.movieDetailsEntity.url);
                      },
                      bottomColor: AppColors.red,
                      text: MovieDetailsConstants.watch,
                      textColor: AppColors.white,
                      textStyle: AppTheme.appTheme.textTheme.displaySmall!
                          .copyWith(color: AppColors.white),
                    ),
                    SizedBox(height: heightQuery * 0.017),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: widthQuery * 0.037,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          buildDataContainer(
                            HomeAssets.likeIcon,
                            '${state.movieDetailsEntity.likeCount}',
                            widthQuery,
                            heightQuery,
                          ),
                          SizedBox(width: widthQuery * 0.017),
                          buildDataContainer(
                            HomeAssets.watchIcon,
                            // "${state.movieDetailsEntity.runTime.toString()}",
                            '${state.movieDetailsEntity.runTime.toRuntime}',
                            widthQuery,
                            heightQuery,
                          ),
                          SizedBox(width: widthQuery * 0.017),
                          buildDataContainer(
                            HomeAssets.starIcon,
                            '${state.movieDetailsEntity.rating}',
                            widthQuery,
                            heightQuery,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: heightQuery * 0.017),

                    if (_isSuggestionsLoading)
                      const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.onPrimary,
                        ),
                      )
                    else if (_suggestions.isNotEmpty)
                      SimilarMovieGridView(
                        title: MovieDetailsConstants.similar,
                        childAspectRatio: 0.8,
                        crossAxisCount: 2,
                        moviesSimilar: _suggestions,
                      ),

                    SizedBox(height: heightQuery * 0.017),
                    buildSummaryWidget(
                      widthQuery,
                      state.movieDetailsEntity.summary,
                    ),
                    SizedBox(height: heightQuery * 0.017),
                    buildGenresWidget(
                      widthQuery,
                      heightQuery,
                      state.movieDetailsEntity.genres.length,
                      state.movieDetailsEntity.genres,
                    ),
                    SizedBox(height: heightQuery * 0.062),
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

  Widget buildSummaryWidget(double widthQuery, String summary) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widthQuery * 0.037),
      child: Column(
        children: [
          summary.isNotEmpty
              ? Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    MovieDetailsConstants.summary,
                    style: AppTheme.appTheme.textTheme.titleLarge,
                  ),
                )
              : const SizedBox.shrink(),
          Align(
            alignment: Alignment.topLeft,
            child: Text(summary, style: AppTheme.appTheme.textTheme.labelLarge),
          ),
        ],
      ),
    );
  }

  Widget buildGenresWidget(
    double widthQuery,
    double heightQuery,
    int lenght,
    List<String> items,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widthQuery * 0.037),
      child: Column(
        children: [
          items.isNotEmpty
              ? Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    MovieDetailsConstants.genres,
                    style: AppTheme.appTheme.textTheme.titleLarge,
                  ),
                )
              : const SizedBox.shrink(),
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
            itemCount: lenght,
            itemBuilder: (context, index) {
              return buildGenreContainer(widthQuery, heightQuery, items[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget buildGenreContainer(
    double widthQuery,
    double heightQuery,
    String item,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.gray,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(item, style: AppTheme.appTheme.textTheme.labelLarge),
      ),
    );
  }
}
