import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/common/utils/resource.dart';

class RegisterState {
  BaseState<User?> registerResource;

  RegisterState({required this.registerResource});
}
