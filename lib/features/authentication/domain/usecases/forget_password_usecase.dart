// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/authentication/data/firebase_auth_service.dart';

@injectable
class ResetPasswordUsecase {
  Future<void> call(BuildContext context, {required String email}) async {
    try {
      await FirebaseAuthService.resetPassword(email: email);
      await FirebaseAuthService.logout(context);
      log('reset password message success');
    } catch (e) {
      log('Reset Password Failed: $e');
      rethrow;
    }
  }
}
