import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/movies/movie_response.dart';

abstract class HomeRemoteDataSource {
  Future<ApiResult<MovieResponse>> getMovies();
}
