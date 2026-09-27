import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movie_detials/data/repository/data_source/remote_data_source/movie_details_remote_data_source.dart';
import 'package:movies_app/features/network/api/api_services.dart';
import 'package:movies_app/features/network/api_resulte.dart';
import 'package:movies_app/features/network/model/response/movie_details/movie_details_response.dart';
import 'package:movies_app/features/network/utils/handle_dio_error.dart';

@Injectable(as: MovieDetailsRemoteDataSource)
class MovieDetailsRemoteDataSourceImp extends MovieDetailsRemoteDataSource {
  final ApiServices _apiServices;
  MovieDetailsRemoteDataSourceImp(this._apiServices);
  @override
  Future<ApiResult<MovieDetailsResponse>> getMovieDetails({
    required int movieDetailsId,
  }) async {
    try {
      var response = await _apiServices.getMovieDetails(movieDetailsId);
      return SuccessApiResult(data: response);
    } on DioException catch (e) {
      return handleDioError(e);
    } catch (e) {
      return FailureApiResult(ServerError());
    }
  }
}
