import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

import '../../data/firebase_auth_service.dart';

@injectable
class RegisterUsecase {
  Future<User?> call({
    required String email,
    required String name,
    required String password,
    required String phoneNumber,
    required String avatar,
  }) async {
    return await FirebaseAuthService.signup(
      email: email,
      password: password,
      name: name,
      phoneNumber: phoneNumber,
      avatar: avatar,
    );
  }
}
