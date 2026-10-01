import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/movie_details/movie_details_response.dart';

abstract class MovieDetailsRemoteDataSource {
  Future<ApiResult<MovieDetailsResponse>> getMovieDetails({
    required int movieDetailsId,
  });
}
