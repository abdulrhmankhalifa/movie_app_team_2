import 'package:flutter/material.dart';
import 'package:movies_app/core/assets/home_assets.dart';
import 'package:movies_app/core/routes/app_router.dart';
import 'package:movies_app/core/theme/colors.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';

import '../../../../../../core/constants/movies_constants.dart';

class AvailableNowSection extends StatefulWidget {
  final List<MovieEntity> movies;

  const AvailableNowSection({super.key, required this.movies});

  @override
  State<AvailableNowSection> createState() => _AvailableNowSectionState();
}

class _AvailableNowSectionState extends State<AvailableNowSection> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.68, initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.movies.isEmpty) return const SizedBox.shrink();

    final currentMovie =
        widget.movies[_currentIndex.clamp(0, widget.movies.length - 1)];
    final bgUrl = currentMovie.backgroundImage.isNotEmpty
        ? currentMovie.backgroundImage
        : currentMovie.largeCoverImage;

    final screenHeight = MediaQuery.of(context).size.height;
    final carouselHeight = (screenHeight * 0.44).clamp(360.0, 420.0);

    return Stack(
      children: [
        // Cinematic Background Backdrop with smooth transition
        Positioned.fill(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: SizedBox.expand(
              key: ValueKey<String>(bgUrl),
              child: Opacity(
                opacity: 0.35,
                child: Image.network(
                  bgUrl,
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height * 0.70,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.expand(),
                ),
              ),
            ),
          ),
        ),

        // Gradient overlay blending into deep background
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: const [
                  AppColors.dark80Opacity,
                  AppColors.dark60Opacity,
                  AppColors.darkOpacity,
                ],
                stops: const [0.0, 0.65, 1.0],
              ),
            ),
          ),
        ),

        // Content: Title and Carousel
        SafeArea(
          bottom: false,
          child: Column(
            children: [
              const SizedBox(height: 12),
              Center(
                child: Image.asset(
                  HomeAssets.availableNowImage,
                  height: MediaQuery.of(context).size.height * 0.099,
                  width: MediaQuery.of(context).size.width * 0.62,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: carouselHeight,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: widget.movies.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final movie = widget.movies[index];
                    return AnimatedBuilder(
                      animation: _pageController,
                      builder: (context, child) {
                        double scale = 1.0;
                        if (_pageController.position.haveDimensions) {
                          final page =
                              _pageController.page ??
                              _pageController.initialPage.toDouble();
                          final diff = (page - index).abs();
                          scale = (1.0 - (diff * 0.15)).clamp(0.85, 1.0);
                        } else {
                          scale = index == _currentIndex ? 1.0 : 0.85;
                        }
                        return Transform.scale(scale: scale, child: child);
                      },
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            AppRouter.movieDetails(
                              movieDetailsId: widget.movies[index].id,
                            ),
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0x99000000),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.network(
                                  movie.largeCoverImage,
                                  fit: BoxFit.cover,
                                  loadingBuilder:
                                      (context, child, loadingProgress) {
                                        if (loadingProgress == null) {
                                          return child;
                                        }
                                        return Container(
                                          color: AppColors.gray,
                                          child: const Center(
                                            child: CircularProgressIndicator(
                                              color: AppColors.onPrimary,
                                              strokeWidth: 2,
                                            ),
                                          ),
                                        );
                                      },
                                  errorBuilder: (context, error, stackTrace) =>
                                      Container(
                                        color: AppColors.gray,
                                        child: const Center(
                                          child: Icon(
                                            Icons.movie_outlined,
                                            color: AppColors.white60Opacity,
                                            size: 48,
                                          ),
                                        ),
                                      ),
                                ),

                                // Subtle bottom gradient
                                Positioned.fill(
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: const [
                                          Colors.transparent,
                                          Colors.transparent,
                                          Color(0x80000000),
                                        ],
                                        stops: const [0.0, 0.6, 1.0],
                                      ),
                                    ),
                                  ),
                                ),

                                // Rating Badge at Top-Left
                                Positioned(
                                  top: 12,
                                  left: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xD9121312),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: Colors.white12,
                                        width: 0.8,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          movie.rating > 0
                                              ? movie.rating.toStringAsFixed(1)
                                              : MoviesConstants.na,
                                          style: const TextStyle(
                                            color: AppColors.white,
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        const Icon(
                                          Icons.star,
                                          color: AppColors.onPrimary,
                                          size: 14,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Center(
                  child: Image.asset(
                    HomeAssets.watchNowImage,
                    height: MediaQuery.of(context).size.height * 0.15,
                    width: MediaQuery.of(context).size.width * 0.82,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
