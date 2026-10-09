import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/common/utils/base_state.dart';

class RegisterState {
  BaseState<User?> registerResource;

  RegisterState({required this.registerResource});
}
