import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/authentication/domain/usecases/google_sign_In_usecase.dart';

import 'package:movies_app/features/authentication/ui/login/cubit_google_sign_in/google_sign_in_state.dart';
import 'package:movies_app/features/common/utils/resource.dart';

@injectable
class GoogleSignInCubit extends Cubit<GoogleSignInState> {
  final GoogleSignInUsecase _googleSignInUsecase;
  GoogleSignInCubit(this._googleSignInUsecase)
    : super(GoogleSignInState(googleSignInResource: Resource.initial()));
  Future googleSignIn() async {
    emit(GoogleSignInState(googleSignInResource: Resource.loading()));
    try {
      final user = await _googleSignInUsecase.call();
      emit(
        GoogleSignInState(googleSignInResource: Resource.success(data: user)),
      );
    } catch (e) {
      emit(
        GoogleSignInState(
          googleSignInResource: Resource.error(errorMessage: e.toString()),
        ),
      );
    }
  }
}
