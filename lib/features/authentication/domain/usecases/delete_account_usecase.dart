import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/core/constants/app_constants.dart';
import 'package:movies_app/core/sheared_prefrences/sheared_prefrences_srevice.dart';
import 'package:movies_app/features/authentication/data/firebase_auth_service.dart';
import 'package:movies_app/features/authentication/data/firebase_firestore_auth_service.dart';

@injectable
class DeleteAccountUsecase {
  Future<bool> call({
    required String id,
    required AuthCredential credential,
  }) async {
    try {
      // 1. Delete user document from Cloud Firestore
      await FirebaseFirestoreAuthService.deleteUserData(id);
      // 2. Delete account from Firebase Auth
      await FirebaseAuthService.deleteAccount(credential: credential);
      // 3. Clear local SharedPreferences and remove saved token/ID
      await SharedPrefService.remove(AppConstants.userIdKey);
      await SharedPrefService.clear();
      log('account and user data deleted successfully');
      return true;
    } catch (e) {
      log('Delete Account Failed: $e');
      rethrow;
    }
  }
}
