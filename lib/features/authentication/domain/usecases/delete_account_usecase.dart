import 'dart:developer';

import 'package:injectable/injectable.dart';
import 'package:movies_app/core/sheared_prefrences/sheared_prefrences_srevice.dart';
import 'package:movies_app/features/authentication/data/firebase_auth_service.dart';
import 'package:movies_app/features/authentication/data/firebase_firestore_auth_service.dart';

@injectable
class DeleteAccountUsecase {
  Future<bool> call({required String id}) async {
    try {
      // 1. Delete user data from Cloud Firestore
      await FirebaseFirestoreAuthService.deleteUserData(id);

      // 2. Delete account from Firebase Auth
      await FirebaseAuthService.deleteAccount();

      // 3. Clear local SharedPreferences
      await SharedPrefService.clear();

      log('account deleted successfully');
      return true;
    } catch (e) {
      log('Delete Account Failed: $e');
      rethrow;
    }
  }
}
