// import 'package:flutter/material.dart';
// import 'package:movies_app/core/theme/colors.dart';
// import 'package:movies_app/features/movies/domain/entity/movie.dart';

// class MovieCard extends StatelessWidget {
//   final MovieEntity movie;
//   final double? width;
//   final double? height;
//   final VoidCallback? onTap;

//   const MovieCard({
//     super.key,
//     required this.movie,
//     this.width,
//     this.height,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         width: width ?? MediaQuery.of(context).size.width * 0.33,
//         height: height ?? MediaQuery.of(context).size.height * 0.23,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: const Color(0x66000000),
//               blurRadius: 6,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(16),
//           child: Stack(
//             fit: StackFit.expand,
//             children: [
//               Image.network(
//                 movie.largeCoverImage,
//                 fit: BoxFit.cover,
//                 loadingBuilder: (context, child, loadingProgress) {
//                   if (loadingProgress == null) return child;
//                   return Container(
//                     color: AppColors.gray,
//                     child: const Center(
//                       child: SizedBox(
//                         width: 24,
//                         height: 24,
//                         child: CircularProgressIndicator(
//                           strokeWidth: 2,
//                           color: AppColors.onPrimary,
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//                 errorBuilder: (context, error, stackTrace) => Container(
//                   color: AppColors.gray,
//                   child: const Center(
//                     child: Icon(
//                       Icons.movie_outlined,
//                       color: AppColors.white60Opacity,
//                       size: 36,
//                     ),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 8,
//                 left: 8,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 8,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: const Color(0xD9121312),
//                     borderRadius: BorderRadius.circular(8),
//                     border: Border.all(color: Colors.white12, width: 0.8),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         movie.rating > 0
//                             ? movie.rating.toStringAsFixed(1)
//                             : 'N/A',
//                         style: const TextStyle(
//                           color: AppColors.white,
//                           fontSize: 12,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(width: 4),
//                       const Icon(
//                         Icons.star,
//                         color: AppColors.onPrimary,
//                         size: 14,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:movies_app/core/common/widgets/poster_card.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';

class MovieCard extends StatelessWidget {
  final MovieEntity movie;
  final double? width;
  final double? height;
  final VoidCallback? onTap;

  const MovieCard({
    super.key,
    required this.movie,
    this.width,
    this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PosterCard(
      imageUrl: movie.largeCoverImage,
      rating: movie.rating,
      width: width,
      height: height,
      onTap: onTap,
    );
  }
}
