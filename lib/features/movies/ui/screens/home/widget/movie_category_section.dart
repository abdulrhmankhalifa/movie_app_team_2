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
  static const int _previewCount = 3;
  // static const double _itemWidt = 140; // عدّليها حسب عرض MovieCard عندك
  static const double _separator = 12;

  final ScrollController _controller = ScrollController();
  bool _expanded = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _expanded = !_expanded);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_controller.hasClients) return;

      if (_expanded) {
        // يمشي scroll للأفلام الجديدة اللي ظهرت
        final target =
            _previewCount *
            (MediaQuery.of(context).size.width * 0.33 + _separator);
        _controller.animateTo(
          target.clamp(0, _controller.position.maxScrollExtent),
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      } else {
        // يرجع لأول القائمة
        _controller.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _openDetails(int id) {
    Navigator.push(context, AppRouter.movieDetails(movieDetailsId: id));
  }

  @override
  Widget build(BuildContext context) {
    if (widget.movies.isEmpty) return const SizedBox.shrink();

    final canExpand = widget.movies.length > _previewCount;
    final visible = _expanded
        ? widget.movies
        : widget.movies.take(_previewCount).toList();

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
              if (canExpand)
                InkWell(
                  onTap: _toggle,
                  borderRadius: BorderRadius.circular(4),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4.0,
                      horizontal: 2.0,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _expanded ? 'See less' : MoviesConstants.seeMore,
                          style: const TextStyle(
                            color: AppColors.onPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          _expanded
                              ? Icons.arrow_back_ios
                              : Icons.arrow_forward_ios,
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
            controller: _controller,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: visible.length,
            separatorBuilder: (_, __) => const SizedBox(width: _separator),
            itemBuilder: (context, i) => MovieCard(
              movie: visible[i],
              onTap: () => _openDetails(visible[i].id),
            ),
          ),
        ),
      ],
    );
  }
}
