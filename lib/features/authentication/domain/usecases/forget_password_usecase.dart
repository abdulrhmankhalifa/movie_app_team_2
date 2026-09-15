import 'dart:developer';

import 'package:injectable/injectable.dart';
import 'package:movies_app/features/authentication/data/firebase_auth_service.dart';

@injectable
class ResetPasswordUsecase {
  Future<void> call({required String email}) async {
    try {
      await FirebaseAuthService.resetPassword(email: email);
      await FirebaseAuthService.logout();
      log('reset password message success');
    } catch (e) {
      log('Reset Password Failed: $e');
      rethrow;
    }
  }
}
