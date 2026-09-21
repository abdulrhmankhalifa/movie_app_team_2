// ignore_for_file: file_names

import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

import '../../data/firebase_auth_service.dart';

@injectable
class GoogleSignInUsecase {
  Future<User?> call() async {
    return await FirebaseAuthService.signInWithGoogle();
  }
}
