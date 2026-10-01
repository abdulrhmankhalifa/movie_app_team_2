import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/core/common/utils/handle_dio_error.dart';
import 'package:movies_app/features/movie_detials/data/repository/data_source/remote_data_source_details_movie/movie_details_remote_data_source.dart';
import 'package:movies_app/features/network/api/api_services.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/movie_details/movie_details_response.dart';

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
      log(response.data?.movie?.toString() ?? "movie is null");
      return SuccessApiResult(data: response);
    } on DioException catch (e) {
      log("DioException: ${e.message}");
      return handleDioError(e);
    } catch (e, stackTrace) {
      log("Parsing Error: $e");
      log("StackTrace: $stackTrace");
      return FailureApiResult(ServerError());
    }
  }
}
