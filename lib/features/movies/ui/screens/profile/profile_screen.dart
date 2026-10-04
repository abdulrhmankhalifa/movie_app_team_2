import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/assets/home_assets.dart';
import 'package:movies_app/core/common/widgets/movie_card.dart';
import 'package:movies_app/core/constants/movies_constants.dart';
import 'package:movies_app/core/di/di.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/features/authentication/data/firebase_auth_service.dart';
import 'package:movies_app/features/movies/ui/screens/profile/cubit/profile_cubit.dart';
import 'package:movies_app/features/movies/ui/screens/profile/widgets/watch_list_card.dart';

import '../../../../../core/assets/auth_assets.dart';
import '../../../../../core/routes/app_router.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../authentication/domain/entity/user_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<String> avatars = AuthAssets.avatars;

  // Compute fresh values dynamically on every rebuild
  int get userAvatar => int.parse(UserModel.user.avatar);
  String get userName => UserModel.user.name;

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;

    return BlocProvider<ProfileCubit>(
      create: (context) =>
          getIt<ProfileCubit>()..getMovieHistory(UserModel.user.id),
      child: Builder(
        builder: (context) {
          return DefaultTabController(
            length: 2,
            child: SafeArea(
              child: Scaffold(
                body: Column(
                  children: [
                    SizedBox(height: heightQuery * 0.03),
                    _buildProfileSection(widthQuery, heightQuery),
                    SizedBox(height: heightQuery * 0.012),
                    _buildEditProfileSection(context, widthQuery, heightQuery),
                    SizedBox(height: heightQuery * 0.02),
                    _buildTabBarSection(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTabBarSection() {
    return Expanded(
      child: Column(
        children: [
          TabBarTheme(
            child: TabBar(
              indicatorColor: AppColors.onPrimary,
              indicatorWeight: 2.0,
              indicatorSize: TabBarIndicatorSize.tab,
              labelStyle: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
                color: AppColors.white,
              ),
              unselectedLabelColor: AppColors.white,
              tabs: const [
                Tab(
                  icon: Icon(
                    Icons.format_list_bulleted_rounded,
                    color: AppColors.onPrimary,
                  ),
                  text: MoviesConstants.watchList,
                ),
                Tab(
                  icon: Icon(Icons.folder, color: AppColors.onPrimary),
                  text: MoviesConstants.history,
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                /// watch list
                _buildWatchList(),

                /// history list
                BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    if (state is ProfileHistoryLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.onPrimary,
                        ),
                      );
                    } else if (state is ProfileHistoryError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    } else if (state is ProfileHistorySuccess) {
                      if (state.movies.isEmpty) {
                        return Center(child: Image.asset(HomeAssets.popCorn));
                      }
                      return GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              childAspectRatio: 0.65,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                        itemCount: state.movies.length,
                        itemBuilder: (gridContext, index) {
                          final movie = state.movies[index];
                          return MovieCard(
                            movie: movie,
                            onTap: () async {
                              await Navigator.push(
                                gridContext,
                                AppRouter.movieDetails(
                                  movieDetailsId: movie.id,
                                ),
                              );
                              if (!mounted) {
                                return;
                              } else {
                                setState(() {});
                                if (mounted) {
                                  // ignore: use_build_context_synchronously
                                  context.read<ProfileCubit>().getMovieHistory(
                                    UserModel.user.id,
                                  );
                                }
                              }
                            },
                          );
                        },
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection(double widthQuery, double heightQuery) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: widthQuery * 0.055,
        vertical: heightQuery * 0.025,
      ),
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: widthQuery * 0.27,
                height: heightQuery * 0.12,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFA8D8E8),
                ),
                child: ClipOval(
                  child: Image.asset(avatars[userAvatar], fit: BoxFit.cover),
                ),
              ),
              SizedBox(height: heightQuery * 0.017),
              SizedBox(
                width: widthQuery * 0.27,
                child: Text(
                  userName,
                  style: AppTheme.appTheme.textTheme.titleLarge!.copyWith(
                    fontSize: 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(width: widthQuery * 0.1),
          Column(
            children: [
              Text(
                '${UserModel.user.favorites.length}',
                style: AppTheme.appTheme.textTheme.titleLarge!.copyWith(
                  fontSize: 18,
                ),
              ),
              SizedBox(height: heightQuery * 0.021),
              Text(
                MoviesConstants.watchList,
                style: AppTheme.appTheme.textTheme.titleLarge!.copyWith(
                  fontSize: 18,
                ),
              ),
            ],
          ),
          SizedBox(width: widthQuery * 0.088),
          Column(
            children: [
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  final historyCount = state is ProfileHistorySuccess
                      ? state.movies.length
                      : 0;
                  return Text(
                    '$historyCount',
                    style: AppTheme.appTheme.textTheme.titleLarge!.copyWith(
                      fontSize: 18,
                    ),
                  );
                },
              ),
              SizedBox(height: heightQuery * 0.021),
              Text(
                MoviesConstants.history,
                style: AppTheme.appTheme.textTheme.titleLarge!.copyWith(
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEditProfileSection(
    BuildContext builderContext,
    double widthQuery,
    double heightQuery,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widthQuery * 0.037),
      child: Row(
        children: [
          SizedBox(
            width: widthQuery * 0.58,
            height: heightQuery * 0.06,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.onPrimary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () async {
                await Navigator.push(context, AppRouter.updateProfile);
                if (!mounted) return;
                setState(() {});
              },
              child: Text(
                MoviesConstants.editProfile,
                style: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          SizedBox(width: widthQuery * 0.023),
          SizedBox(
            width: widthQuery * 0.31,
            height: heightQuery * 0.06,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.red,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                FirebaseAuthService.logout(builderContext);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    MoviesConstants.exit,
                    style: AppTheme.appTheme.textTheme.titleMedium!.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(width: widthQuery * 0.014),
                  Icon(Icons.exit_to_app, color: AppColors.white),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWatchList() {
    final favorites = UserModel.user.favorites;

    if (favorites.isEmpty) {
      return Center(child: Image.asset(HomeAssets.popCorn));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.65,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final movie = favorites[index];
        return WatchListCard(
          movie: movie,
          onTap: () async {
            await Navigator.push(
              context,
              AppRouter.movieDetails(movieDetailsId: movie.id),
            );
            if (!mounted) return;
            setState(() {});
            if (context.mounted) {
              context.read<ProfileCubit>().getMovieHistory(UserModel.user.id);
            }
          },
        );
      },
    );
  }
}
