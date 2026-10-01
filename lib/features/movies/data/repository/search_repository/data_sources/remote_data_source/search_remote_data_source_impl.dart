import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/core/common/utils/handle_dio_error.dart';
import 'package:movies_app/features/movies/data/repository/search_repository/data_sources/remote_data_source/search_remote_data_source.dart';
import 'package:movies_app/features/network/api/api_services.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/movies/movie_response.dart';

@Injectable(as: SearchRemoteDataSource)
class SearchRemoteDataSourceImpl extends SearchRemoteDataSource {
  final ApiServices _apiServices;

  SearchRemoteDataSourceImpl(this._apiServices);

  @override
  Future<ApiResult<MovieResponse>> searchMovies(String query) async {
    try {
      var response = await _apiServices.searchMovies(query);
      return SuccessApiResult(data: response);
    } on DioException catch (e) {
      return handleDioError(e);
    } catch (e) {
      return FailureApiResult(ServerError());
    }
  }
}
