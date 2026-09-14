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
    id = json['id'];
    email = json['email'];
    name = json['name'];
    phoneNumber = json['phoneNumber'];
    avatar = json['avatar'];
    favorites = (json['favorites'] as List<dynamic>)
        .map((id) => id as String)
        .toList();
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'avatar': avatar,
      'favorites': favorites,
    };
  }
  // bool isFavorite(String movieId) {
  //   return favorites.contains(movieId);
  // }
}
