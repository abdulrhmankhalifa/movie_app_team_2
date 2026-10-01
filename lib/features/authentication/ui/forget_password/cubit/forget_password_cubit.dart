import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/core/common/utils/resource.dart';
import 'package:movies_app/core/constants/app_constants.dart';
import 'package:movies_app/features/authentication/domain/usecases/forget_password_usecase.dart';
import 'package:movies_app/features/authentication/ui/forget_password/cubit/forget_password_state.dart';

import '../../../../../core/theme/colors.dart';

@injectable
class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  final ResetPasswordUsecase _forgetPasswordUsecase;

  ForgetPasswordCubit(this._forgetPasswordUsecase)
    : super(ForgetPasswordState(forgetPasswordResource: BaseState.initial()));

  Future<void> resetPassword(
    BuildContext context, {
    required String email,
  }) async {
    emit(ForgetPasswordState(forgetPasswordResource: BaseState.loading()));
    try {
      await _forgetPasswordUsecase.call(context, email: email);
      emit(ForgetPasswordState(forgetPasswordResource: BaseState.success()));
      Fluttertoast.showToast(
        msg: AppConstants.resetPasswordSent,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.green,
        textColor: AppColors.white,
        fontSize: 16,
      );
    } catch (e) {
      emit(
        ForgetPasswordState(
          forgetPasswordResource: BaseState.error(errorMessage: e.toString()),
        ),
      );
      Fluttertoast.showToast(
        msg: AppConstants.resetPasswordFailed,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
        fontSize: 16,
      );
    }
  }
}
