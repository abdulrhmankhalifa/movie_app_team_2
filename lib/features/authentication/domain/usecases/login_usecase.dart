import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

import '../../data/firebase_auth_service.dart';
@injectable
class LoginUsecase {
  Future<User?> call({
    required String email,
    required String password,
  }) async {
    return await FirebaseAuthService.signin(
      email: email,
      password: password,
    );
  }
}
