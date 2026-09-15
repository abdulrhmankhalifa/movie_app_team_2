import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/authentication/domain/usecases/register_usecase.dart';
import 'package:movies_app/features/authentication/ui/register/cubit/register_state.dart';
import 'package:movies_app/features/common/utils/resource.dart';

import '../../../../../core/app_constants.dart';
import '../../../../../core/theme/colors.dart';

@injectable
class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUsecase _registerUsecase;

  RegisterCubit(this._registerUsecase)
    : super(RegisterState(registerResource: Resource.initial()));

  Future<void> signUp({
    required String email,
    required String name,
    required String password,
    required String phoneNumber,
    required String avatar,
  }) async {
    emit(RegisterState(registerResource: Resource.loading()));
    try {
      final user = await _registerUsecase.call(
        email: email,
        password: password,
        name: name,
        phoneNumber: phoneNumber,
        avatar: avatar,
      );
      if (user != null) {
        emit(RegisterState(registerResource: Resource.success(data: user)));
        Fluttertoast.showToast(
          msg: AppConstants.registerSuccess,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
          fontSize: 16,
        );
      } else {
        emit(
          RegisterState(
            registerResource: Resource.error(
              errorMessage: 'Register failed. Please check your credentials.',
            ),
          ),
        );
        Fluttertoast.showToast(
          msg: AppConstants.registerFailed,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.red,
          textColor: AppColors.white,
          fontSize: 16,
        );
      }
    } catch (e) {
      emit(
        RegisterState(
          registerResource: Resource.error(errorMessage: e.toString()),
        ),
      );
      Fluttertoast.showToast(
        msg: AppConstants.registerFailed,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
        fontSize: 16,
      );
    }
  }
}
