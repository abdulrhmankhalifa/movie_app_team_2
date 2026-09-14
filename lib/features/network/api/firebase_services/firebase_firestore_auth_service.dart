import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/app_constants.dart';
import '../../models/firebase_model/user_model.dart';

abstract class FirebaseFirestoreAuthService {
  static final FirebaseFirestore db = FirebaseFirestore.instance;

  static Future registerUserInFirestore(UserModel user) async {
    /// add the user in firestore
    var collection = FirebaseFirestore.instance.collection(
      AppConstants.usersCollection,
    );
    collection.doc(user.id).set(user.toJson());
  }

  static Future<UserModel> getUserFromFirestore(String id) async {
    var collection = FirebaseFirestore.instance.collection(
      AppConstants.usersCollection,
    );
    var docSnapShot = await collection.doc(id).get();
    Map<String, dynamic> json = docSnapShot.data() ?? {};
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
      print('update data successfully');
    } catch (e) {
      print('some error happen $e');
    }
  }
}
