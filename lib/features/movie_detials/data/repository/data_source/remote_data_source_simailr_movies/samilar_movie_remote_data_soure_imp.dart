import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/core/common/utils/handle_dio_error.dart';
import 'package:movies_app/features/movie_detials/data/repository/data_source/remote_data_source_simailr_movies/samilar_movie_remote_data_soure.dart';
import 'package:movies_app/features/network/api/api_services.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/suggestion/suggestions_response.dart';

@Injectable(as: SamilarMovieRemoteDataSoure)
class SamilarMovieRemoteDataSoureImp extends SamilarMovieRemoteDataSoure {
  final ApiServices _apiServices;
  SamilarMovieRemoteDataSoureImp(this._apiServices);
  @override
  Future<ApiResult<SuggestionsResponse>> getSuggestionMovies({
    required int movieId,
  }) async {
    try {
      var response = await _apiServices.getMovieSuggestions(movieId);
      log(response.data?.movieCount.toString() ?? "movie is null");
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
