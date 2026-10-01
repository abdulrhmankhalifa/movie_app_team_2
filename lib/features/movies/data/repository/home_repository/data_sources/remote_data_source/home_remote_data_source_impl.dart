import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/core/common/utils/handle_dio_error.dart';
import 'package:movies_app/features/movies/data/repository/home_repository/data_sources/remote_data_source/home_remote_data_source.dart';
import 'package:movies_app/features/network/api/api_services.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/movies/movie_response.dart';

@Injectable(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  final ApiServices _apiServices;

  HomeRemoteDataSourceImpl(this._apiServices);

  @override
  Future<ApiResult<MovieResponse>> getMovies() async {
    try {
      var response = await _apiServices.getMovies();
      return SuccessApiResult(data: response);
    } on DioException catch (e) {
      return handleDioError(e);
    } catch (e) {
      return FailureApiResult(ServerError());
    }
  }
}
