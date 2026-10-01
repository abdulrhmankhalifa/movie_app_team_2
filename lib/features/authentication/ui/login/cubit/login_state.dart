import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/common/utils/resource.dart';

class LoginState {
  BaseState<User?> loginResource;

  LoginState({required this.loginResource});
}
