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

import '../../features/authentication/domain/usecases/login_usecase.dart'
    as _i995;
import '../../features/authentication/domain/usecases/register_usecase.dart'
    as _i257;
import '../../features/authentication/ui/login/cubit/login_cubit.dart' as _i229;
import '../../features/authentication/ui/register/cubit/register_cubit.dart'
    as _i860;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i995.LoginUsecase>(() => _i995.LoginUsecase());
    gh.factory<_i257.RegisterUsecase>(() => _i257.RegisterUsecase());
    gh.factory<_i229.LoginCubit>(
      () => _i229.LoginCubit(gh<_i995.LoginUsecase>()),
    );
    gh.factory<_i860.RegisterCubit>(
      () => _i860.RegisterCubit(gh<_i257.RegisterUsecase>()),
    );
    return this;
  }
}
