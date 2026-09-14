import 'package:firebase_auth/firebase_auth.dart';
import '../../../../common/utils/resource.dart';

class LoginState {
  Resource<User?> loginResource;

  LoginState({required this.loginResource});
}

