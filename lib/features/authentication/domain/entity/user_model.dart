import '../../../../core/constants/authentication_constants.dart';

class UserModel {
  static late UserModel user;
  late String id;
  late String email;
  late String name;
  late String phoneNumber;
  late String avatar;
  late List<String> favorites;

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
    favorites = (json[UserHardCoded.favorites] as List<dynamic>)
        .map((id) => id as String)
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
  // bool isFavorite(String movieId) {
  //   return favorites.contains(movieId);
  // }
}
