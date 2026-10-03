import 'package:movies_app/core/constants/movies_constants.dart';

class WatchListMovie {
  late int id;
  late String image;
  late num rating;

  WatchListMovie({required this.id, required this.image, required this.rating});

  WatchListMovie.fromJson(Map<String, dynamic> json) {
    id = json[ModelMoviesConstants.id];
    image = json[ModelMoviesConstants.largeCoverImage];
    rating = json[ModelMoviesConstants.rating];
  }

  Map<String, dynamic> toJson() => {
    ModelMoviesConstants.id: id,
    ModelMoviesConstants.largeCoverImage: image,
    ModelMoviesConstants.rating: rating,
  };
}
