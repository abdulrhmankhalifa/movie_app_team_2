// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/authentication/domain/usecases/delete_account_usecase.dart'
    as _i758;
import '../../features/authentication/domain/usecases/forget_password_usecase.dart'
    as _i25;
import '../../features/authentication/domain/usecases/google_sign_In_usecase.dart'
    as _i438;
import '../../features/authentication/domain/usecases/login_usecase.dart'
    as _i995;
import '../../features/authentication/domain/usecases/register_usecase.dart'
    as _i257;
import '../../features/authentication/domain/usecases/update_profile_usecase.dart'
    as _i899;
import '../../features/authentication/ui/forget_password/cubit/forget_password_cubit.dart'
    as _i416;
import '../../features/authentication/ui/login/cubit/login_cubit.dart' as _i229;
import '../../features/authentication/ui/login/cubit_google_sign_in/google_sign_in_cubit.dart'
    as _i849;
import '../../features/authentication/ui/register/cubit/register_cubit.dart'
    as _i860;
import '../../features/authentication/ui/update_profile/cubit/update_profile_cubit.dart'
    as _i236;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i758.DeleteAccountUsecase>(() => _i758.DeleteAccountUsecase());
    gh.factory<_i25.ResetPasswordUsecase>(() => _i25.ResetPasswordUsecase());
    gh.factory<_i438.GoogleSignInUsecase>(() => _i438.GoogleSignInUsecase());
    gh.factory<_i995.LoginUsecase>(() => _i995.LoginUsecase());
    gh.factory<_i257.RegisterUsecase>(() => _i257.RegisterUsecase());
    gh.factory<_i899.UpdateProfileUsecase>(() => _i899.UpdateProfileUsecase());
    gh.factory<_i229.LoginCubit>(
      () => _i229.LoginCubit(gh<_i995.LoginUsecase>()),
    );
    gh.factory<_i860.RegisterCubit>(
      () => _i860.RegisterCubit(gh<_i257.RegisterUsecase>()),
    );
    gh.factory<_i416.ForgetPasswordCubit>(
      () => _i416.ForgetPasswordCubit(gh<_i25.ResetPasswordUsecase>()),
    );
    gh.factory<_i236.UpdateProfileCubit>(
      () => _i236.UpdateProfileCubit(
        gh<_i899.UpdateProfileUsecase>(),
        gh<_i758.DeleteAccountUsecase>(),
      ),
    );
    gh.factory<_i849.GoogleSignInCubit>(
      () => _i849.GoogleSignInCubit(gh<_i438.GoogleSignInUsecase>()),
    );
    return this;
  }
}
