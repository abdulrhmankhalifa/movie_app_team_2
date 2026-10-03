import 'package:flutter/material.dart';
import 'package:movies_app/core/common/widgets/poster_image.dart';
import 'package:movies_app/core/common/widgets/rating_badge.dart';
import 'package:movies_app/core/theme/colors.dart';

class PosterCard extends StatelessWidget {
  final String imageUrl;
  final double rating;
  final double? width;
  final double? height;
  final VoidCallback? onTap;

  const PosterCard({
    super.key,
    required this.imageUrl,
    required this.rating,
    this.width,
    this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return InkWell(
      onTap: onTap,
      child: Container(
        width: width ?? size.width * 0.33,
        height: height ?? size.height * 0.23,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x66000000),
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              PosterImage(url: imageUrl),
              Positioned(top: 8, left: 8, child: RatingBadge(rating: rating)),
            ],
          ),
        ),
      ),
    );
  }
}
