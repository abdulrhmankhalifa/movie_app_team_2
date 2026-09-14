import 'dart:developer';

import 'package:injectable/injectable.dart';
import 'package:movies_app/features/authentication/data/firebase_firestore_auth_service.dart';

@injectable
class UpdateProfileUsecase {
  Future<bool> call({
    required String name,
    required String phoneNumber,
    required String avatar,
  }) async {
    try {
      await FirebaseFirestoreAuthService.updateNameAndPhoneNumberAndAvatar(
        name,
        phoneNumber,
        avatar,
      );
      log('Data Updated success');
      return true;
    } catch (e) {
      log('Data Updated Fail');
      return false;
    }
  }
}
