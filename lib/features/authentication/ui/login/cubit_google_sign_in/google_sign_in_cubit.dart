import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/core/common/utils/resource.dart';
import 'package:movies_app/features/authentication/domain/usecases/google_sign_In_usecase.dart';
import 'package:movies_app/features/authentication/ui/login/cubit_google_sign_in/google_sign_in_state.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/colors.dart';

@injectable
class GoogleSignInCubit extends Cubit<GoogleSignInState> {
  final GoogleSignInUsecase _googleSignInUsecase;
  GoogleSignInCubit(this._googleSignInUsecase)
    : super(GoogleSignInState(googleSignInResource: BaseState.initial()));
  Future<void> googleSignIn() async {
    emit(GoogleSignInState(googleSignInResource: BaseState.loading()));
    try {
      final user = await _googleSignInUsecase.call();
      if (user == null) {
        emit(GoogleSignInState(googleSignInResource: BaseState.initial()));
        return;
      }
      emit(
        GoogleSignInState(googleSignInResource: BaseState.success(data: user)),
      );
      Fluttertoast.showToast(
        msg: AppConstants.loginSuccess,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.green,
        textColor: AppColors.white,
        fontSize: 16,
      );
    } catch (e) {
      emit(
        GoogleSignInState(
          googleSignInResource: BaseState.error(errorMessage: e.toString()),
        ),
      );
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
        fontSize: 16,
      );
    }
  }
}
