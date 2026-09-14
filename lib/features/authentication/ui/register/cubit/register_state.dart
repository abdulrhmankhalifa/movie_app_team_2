import 'package:firebase_auth/firebase_auth.dart';

import '../../../../common/utils/resource.dart';

class RegisterState {
  Resource<User?> registerResource;

  RegisterState({required this.registerResource});
}
