import '../../../../core/constants/authentication_constants.dart';
import '../../../../core/constants/movies_constants.dart';

class UserModel {
  static late UserModel user;
  late String id;
  late String email;
  late String name;
  late String phoneNumber;
  late String avatar;
  late List<WatchListMovie> favorites;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.phoneNumber,
    required this.avatar,
    required this.favorites,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json[UserHardCoded.id];
    email = json[UserHardCoded.email];
    name = json[UserHardCoded.name];
    phoneNumber = json[UserHardCoded.phoneNumber];
    avatar = json[UserHardCoded.avatar];
    favorites = ((json[UserHardCoded.favorites] ?? []) as List<dynamic>)
        .map((e) => WatchListMovie.fromJson(e as Map<String, dynamic>))
        .toList();
  }
  Map<String, dynamic> toJson() {
    return {
      UserHardCoded.id: id,
      UserHardCoded.name: name,
      UserHardCoded.email: email,
      UserHardCoded.phoneNumber: phoneNumber,
      UserHardCoded.avatar: avatar,
      UserHardCoded.favorites: favorites,
    };
  }

  bool isFavorite(int movieId) {
    return favorites.any((m) => m.id == movieId);
  }
}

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
