import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/colors.dart';

class PosterImage extends StatelessWidget {
  final String url;
  const PosterImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          color: AppColors.gray,
          child: const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.onPrimary,
              ),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => Container(
        color: AppColors.gray,
        child: const Center(
          child: Icon(
            Icons.movie_outlined,
            color: AppColors.white60Opacity,
            size: 36,
          ),
        ),
      ),
    );
  }
}
