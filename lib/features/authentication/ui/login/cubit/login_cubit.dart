import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/core/common/utils/resource.dart';
import 'package:movies_app/features/authentication/domain/usecases/login_usecase.dart';
import 'package:movies_app/features/authentication/ui/login/cubit/login_state.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/theme/colors.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase _loginUsecase;

  LoginCubit(this._loginUsecase)
    : super(LoginState(loginResource: BaseState.initial()));

  Future<void> login({required String email, required String password}) async {
    emit(LoginState(loginResource: BaseState.loading()));
    try {
      final user = await _loginUsecase.call(email: email, password: password);
      if (user != null) {
        emit(LoginState(loginResource: BaseState.success(data: user)));
        Fluttertoast.showToast(
          msg: AppConstants.loginSuccess,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
          fontSize: 16,
        );
      } else {
        emit(
          LoginState(
            loginResource: BaseState.error(
              errorMessage: AppConstants.loginFailed,
            ),
          ),
        );
        Fluttertoast.showToast(
          msg: AppConstants.loginFailed,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.red,
          textColor: AppColors.white,
          fontSize: 16,
        );
      }
    } catch (e) {
      emit(
        LoginState(loginResource: BaseState.error(errorMessage: e.toString())),
      );
      Fluttertoast.showToast(
        msg: AppConstants.loginFailed,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
        fontSize: 16,
      );
    }
  }
}
