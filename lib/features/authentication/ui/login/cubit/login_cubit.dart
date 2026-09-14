import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/authentication/domain/usecases/login_usecase.dart';
import 'package:movies_app/features/authentication/ui/login/cubit/login_state.dart';
import 'package:movies_app/features/common/utils/resource.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase _loginUsecase;

  LoginCubit(this._loginUsecase)
    : super(LoginState(loginResource: Resource.initial()));

  Future<void> login({required String email, required String password}) async {
    emit(LoginState(loginResource: Resource.loading()));
    try {
      final user = await _loginUsecase.call(email: email, password: password);
      if (user != null) {
        emit(LoginState(loginResource: Resource.success(data: user)));
      } else {
        emit(
          LoginState(
            loginResource: Resource.error(
              errorMessage: 'Login failed. Please check your credentials.',
            ),
          ),
        );
      }
    } catch (e) {
      emit(
        LoginState(loginResource: Resource.error(errorMessage: e.toString())),
      );
    }
  }
}
