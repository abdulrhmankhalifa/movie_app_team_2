import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';

abstract class HomeRepository {
  Future<ApiResult<List<MovieEntity>>> getMovies();
}
