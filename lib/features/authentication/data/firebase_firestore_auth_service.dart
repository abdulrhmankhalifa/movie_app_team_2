import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:movies_app/features/movie_detials/domain/entity/watch_list.dart';

import '../../../core/constants/app_constants.dart';
import '../domain/entity/user_model.dart';

abstract class FirebaseFirestoreAuthService {
  static final FirebaseFirestore db = FirebaseFirestore.instance;

  static Future<void> registerUserInFirestore(UserModel user) async {
    try {
      await db
          .collection(AppConstants.usersCollection)
          .doc(user.id)
          .set(user.toJson());
      log('data saved successfully');
    } catch (e) {
      log('some error happen $e');
      rethrow;
    }
  }

  static Future<UserModel?> getUserFromFirestore(String id) async {
    var collection = FirebaseFirestore.instance.collection(
      AppConstants.usersCollection,
    );
    var docSnapShot = await collection.doc(id).get();
    if (!docSnapShot.exists || docSnapShot.data() == null) {
      return null;
    }
    Map<String, dynamic> json = docSnapShot.data()!;
    return UserModel.fromJson(json);
  }

  static Future<void> updateNameAndPhoneNumberAndAvatar(
    String name,
    String phoneNumber,
    String avatar,
  ) async {
    try {
      await db
          .collection(AppConstants.usersCollection)
          .doc(UserModel.user.id)
          .update({'name': name, 'phoneNumber': phoneNumber, 'avatar': avatar});
      UserModel.user.name = name;
      UserModel.user.phoneNumber = phoneNumber;
      UserModel.user.avatar = avatar;
      log('update data successfully');
    } catch (e) {
      log('some error happen $e');
      rethrow;
    }
  }

  static Future<void> deleteUserData(String id) async {
    try {
      await db.collection(AppConstants.usersCollection).doc(id).delete();
      log('User data deleted from firestore successfully');
    } catch (e) {
      log('Error deleting user data: $e');
      rethrow;
    }
  }

  static Future<void> addMovieToFavorite({
    required int id,
    required String image,
    required num rating,
  }) async {
    print('addMovieToFavorite called: $id');

    if (UserModel.user.favorites.any((m) => m.id == id)) {
      print('already in favorites, skipping');
      return;
    }

    final movie = WatchListMovie(id: id, image: image, rating: rating);

    try {
      await db
          .collection(AppConstants.usersCollection)
          .doc(UserModel.user.id)
          .update({
            'favorites': FieldValue.arrayUnion([movie.toJson()]),
          });
      UserModel.user.favorites.add(movie);
      print('added successfully');
    } catch (e) {
      print('add failed: $e');
      rethrow;
    }
  }

  static Future<void> removeMovieFromFavorite(int id) async {
    final updated = UserModel.user.favorites.where((m) => m.id != id).toList();

    await db
        .collection(AppConstants.usersCollection)
        .doc(UserModel.user.id)
        .update({'favorites': updated.map((m) => m.toJson()).toList()});

    UserModel.user.favorites = updated;
  }
}
