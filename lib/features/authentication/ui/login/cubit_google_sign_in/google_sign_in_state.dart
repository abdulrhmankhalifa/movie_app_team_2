import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/core/common/utils/base_state.dart';

class GoogleSignInState {
  BaseState<User?> googleSignInResource;
  GoogleSignInState({required this.googleSignInResource});
}
