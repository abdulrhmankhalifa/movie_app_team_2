// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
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
import '../../features/movie_detials/data/mapper/movie_details_mapper.dart'
    as _i88;
import '../../features/movie_detials/data/mapper/suggestions_mapper.dart'
    as _i77;
import '../../features/movie_detials/data/repository/data_source/remote_data_source_details_movie/movie_details_remote_data_source.dart'
    as _i1040;
import '../../features/movie_detials/data/repository/data_source/remote_data_source_details_movie/movie_details_remote_data_source_imp.dart'
    as _i803;
import '../../features/movie_detials/data/repository/data_source/remote_data_source_simailr_movies/samilar_movie_remote_data_soure.dart'
    as _i357;
import '../../features/movie_detials/data/repository/data_source/remote_data_source_simailr_movies/samilar_movie_remote_data_soure_imp.dart'
    as _i866;
import '../../features/movie_detials/data/repository/movie_details_repository_imp.dart'
    as _i56;
import '../../features/movie_detials/data/repository/similar_movie_repository_imp.dart'
    as _i698;
import '../../features/movie_detials/domain/repository/movie_details_repository.dart'
    as _i6;
import '../../features/movie_detials/domain/repository/simailr_movie_repository.dart'
    as _i1061;
import '../../features/movie_detials/domain/usecases/get_movie_details_usecase.dart'
    as _i108;
import '../../features/movie_detials/domain/usecases/get_suggetions_movie_usecase.dart'
    as _i19;
import '../../features/movie_detials/ui/cubit/cubit/movie_details_cubit.dart'
    as _i136;
import '../../features/movies/data/mapper/movie_mapper.dart' as _i133;
import '../../features/movies/data/repository/home_repository/data_sources/remote_data_source/home_remote_data_source.dart'
    as _i650;
import '../../features/movies/data/repository/home_repository/data_sources/remote_data_source/home_remote_data_source_impl.dart'
    as _i244;
import '../../features/movies/data/repository/home_repository/home_repository_impl.dart'
    as _i518;
import '../../features/movies/data/repository/profile_repository/offline_data_source/history_offline_data_source.dart'
    as _i632;
import '../../features/movies/data/repository/profile_repository/offline_data_source/history_offline_data_source_impl.dart'
    as _i1024;
import '../../features/movies/data/repository/profile_repository/profile_repository_impl.dart'
    as _i423;
import '../../features/movies/data/repository/search_repository/data_sources/remote_data_source/search_remote_data_source.dart'
    as _i951;
import '../../features/movies/data/repository/search_repository/data_sources/remote_data_source/search_remote_data_source_impl.dart'
    as _i918;
import '../../features/movies/data/repository/search_repository/search_repository_impl.dart'
    as _i35;
import '../../features/movies/domain/repository/home_repository.dart' as _i163;
import '../../features/movies/domain/repository/profile_repository.dart'
    as _i446;
import '../../features/movies/domain/repository/search_repository.dart'
    as _i569;
import '../../features/movies/domain/usecase/get_movie_history_usecase.dart'
    as _i64;
import '../../features/movies/domain/usecase/get_movies_usecase.dart' as _i1050;
import '../../features/movies/domain/usecase/save_movie_history_usecase.dart'
    as _i621;
import '../../features/movies/domain/usecase/search_movies_usecase.dart'
    as _i1035;
import '../../features/movies/ui/screens/home/cubit/home_cubit.dart' as _i12;
import '../../features/movies/ui/screens/profile/cubit/profile_cubit.dart'
    as _i719;
import '../../features/movies/ui/screens/search/cubit/search_cubit.dart'
    as _i994;
import '../../features/network/api/api_services.dart' as _i392;
import 'network_module.dart' as _i567;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkModule = _$NetworkModule();
    gh.factory<_i361.Dio>(() => networkModule.dio);
    gh.factory<_i758.DeleteAccountUsecase>(() => _i758.DeleteAccountUsecase());
    gh.factory<_i25.ResetPasswordUsecase>(() => _i25.ResetPasswordUsecase());
    gh.factory<_i438.GoogleSignInUsecase>(() => _i438.GoogleSignInUsecase());
    gh.factory<_i995.LoginUsecase>(() => _i995.LoginUsecase());
    gh.factory<_i257.RegisterUsecase>(() => _i257.RegisterUsecase());
    gh.factory<_i899.UpdateProfileUsecase>(() => _i899.UpdateProfileUsecase());
    gh.factory<_i88.MovieDetailsMapper>(() => _i88.MovieDetailsMapper());
    gh.factory<_i77.SuggestionsMapper>(() => _i77.SuggestionsMapper());
    gh.factory<_i133.MovieMapper>(() => _i133.MovieMapper());
    gh.factory<_i229.LoginCubit>(
      () => _i229.LoginCubit(gh<_i995.LoginUsecase>()),
    );
    gh.factory<_i392.ApiServices>(() => _i392.ApiServices(gh<_i361.Dio>()));
    gh.factory<_i632.HistoryOfflineDataSource>(
      () => _i1024.HistoryOfflineDataSourceImpl(),
    );
    gh.factory<_i860.RegisterCubit>(
      () => _i860.RegisterCubit(gh<_i257.RegisterUsecase>()),
    );
    gh.factory<_i650.HomeRemoteDataSource>(
      () => _i244.HomeRemoteDataSourceImpl(gh<_i392.ApiServices>()),
    );
    gh.factory<_i357.SamilarMovieRemoteDataSoure>(
      () => _i866.SamilarMovieRemoteDataSoureImp(gh<_i392.ApiServices>()),
    );
    gh.factory<_i1040.MovieDetailsRemoteDataSource>(
      () => _i803.MovieDetailsRemoteDataSourceImp(gh<_i392.ApiServices>()),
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
    gh.factory<_i951.SearchRemoteDataSource>(
      () => _i918.SearchRemoteDataSourceImpl(gh<_i392.ApiServices>()),
    );
    gh.factory<_i849.GoogleSignInCubit>(
      () => _i849.GoogleSignInCubit(gh<_i438.GoogleSignInUsecase>()),
    );
    gh.factory<_i446.ProfileRepository>(
      () => _i423.ProfileRepositoryImpl(gh<_i632.HistoryOfflineDataSource>()),
    );
    gh.factory<_i163.HomeRepository>(
      () => _i518.HomeRepositoryImpl(
        gh<_i650.HomeRemoteDataSource>(),
        gh<_i133.MovieMapper>(),
      ),
    );
    gh.factory<_i64.GetMovieHistoryUsecase>(
      () => _i64.GetMovieHistoryUsecase(gh<_i446.ProfileRepository>()),
    );
    gh.factory<_i621.SaveMovieHistoryUsecase>(
      () => _i621.SaveMovieHistoryUsecase(gh<_i446.ProfileRepository>()),
    );
    gh.factory<_i1050.GetMoviesUseCase>(
      () => _i1050.GetMoviesUseCase(gh<_i163.HomeRepository>()),
    );
    gh.factory<_i6.MovieDetailsRepository>(
      () => _i56.MovieDetailsRepositoryImp(
        gh<_i88.MovieDetailsMapper>(),
        gh<_i1040.MovieDetailsRemoteDataSource>(),
      ),
    );
    gh.factory<_i719.ProfileCubit>(
      () => _i719.ProfileCubit(gh<_i64.GetMovieHistoryUsecase>()),
    );
    gh.factory<_i569.SearchRepository>(
      () => _i35.SearchRepositoryImpl(
        gh<_i951.SearchRemoteDataSource>(),
        gh<_i133.MovieMapper>(),
      ),
    );
    gh.factory<_i108.GetMovieDetailsUsecase>(
      () => _i108.GetMovieDetailsUsecase(gh<_i6.MovieDetailsRepository>()),
    );
    gh.factory<_i1061.SimailrMovieRepository>(
      () => _i698.SimilarMovieRepositoryImp(
        gh<_i357.SamilarMovieRemoteDataSoure>(),
        gh<_i77.SuggestionsMapper>(),
      ),
    );
    gh.factory<_i1035.SearchMoviesUseCase>(
      () => _i1035.SearchMoviesUseCase(gh<_i569.SearchRepository>()),
    );
    gh.factory<_i994.SearchCubit>(
      () => _i994.SearchCubit(gh<_i1035.SearchMoviesUseCase>()),
    );
    gh.factory<_i19.GetSuggetionsMovieUsecase>(
      () => _i19.GetSuggetionsMovieUsecase(gh<_i1061.SimailrMovieRepository>()),
    );
    gh.factory<_i136.MovieDetailsCubit>(
      () => _i136.MovieDetailsCubit(
        gh<_i108.GetMovieDetailsUsecase>(),
        gh<_i19.GetSuggetionsMovieUsecase>(),
      ),
    );
    gh.factory<_i12.HomeCubit>(
      () => _i12.HomeCubit(gh<_i1050.GetMoviesUseCase>()),
    );
    return this;
  }
}

class _$NetworkModule extends _i567.NetworkModule {}
