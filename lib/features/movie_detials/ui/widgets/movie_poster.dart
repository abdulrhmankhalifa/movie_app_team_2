import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:movies_app/features/movie_detials/domain/entity/movie_details.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/colors.dart';
import '../../../authentication/data/firebase_firestore_auth_service.dart';
import '../../../authentication/domain/entity/user_model.dart';

class MoviePoster extends StatefulWidget {
  final int movieId;
  final MovieDetailsEntity movieDetailsEntity;
  final Function() onpressed;
  const MoviePoster({
    super.key,
    required this.movieId,
    required this.movieDetailsEntity,
    required this.onpressed,
  });

  @override
  State<MoviePoster> createState() => _MoviePosterState();
}

class _MoviePosterState extends State<MoviePoster> {
  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(widget.movieDetailsEntity.image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              AppColors.dark60Opacity,
              AppColors.dark80Opacity,
              AppColors.darkOpacity,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: widget.onpressed,
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.white,
                        size: 40,
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        try {
                          if (UserModel.user.isFavorite(widget.movieId)) {
                            await FirebaseFirestoreAuthService.removeMovieFromFavorite(
                              widget.movieId,
                            );
                          } else {
                            await FirebaseFirestoreAuthService.addMovieToFavorite(
                              id: widget.movieId,
                              image: widget.movieDetailsEntity.image,
                              rating: widget.movieDetailsEntity.rating,
                            );
                          }
                          setState(() {});
                        } catch (e) {
                          Fluttertoast.showToast(
                            msg: e.toString(),
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.BOTTOM,
                            backgroundColor: AppColors.red,
                            textColor: AppColors.white,
                            fontSize: 16,
                          );
                        }
                      },
                      icon: Icon(
                        UserModel.user.isFavorite(widget.movieId)
                            ? Icons.bookmark
                            : Icons.bookmark_border_outlined,
                        color: AppColors.white,
                        size: 30,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: heightQuery * 0.4),
                Text(
                  widget.movieDetailsEntity.title,
                  style: AppTheme.appTheme.textTheme.titleLarge,
                ),
                SizedBox(height: heightQuery * 0.025),
                Text(
                  '${widget.movieDetailsEntity.year}',
                  style: AppTheme.appTheme.textTheme.displaySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
