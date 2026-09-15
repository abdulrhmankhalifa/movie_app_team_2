import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/features/common/utils/resource.dart';

class GoogleSignInState {
  Resource<User?> googleSignInResource;
  GoogleSignInState({required this.googleSignInResource});
}
