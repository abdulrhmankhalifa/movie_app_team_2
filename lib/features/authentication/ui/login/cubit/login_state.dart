import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/common/utils/base_state.dart';

class LoginState {
  BaseState<User?> loginResource;

  LoginState({required this.loginResource});
}
