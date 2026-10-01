import 'package:movies_app/features/movie_detials/domain/entity/movie_details.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';

abstract class MovieDetailsRepository {
  Future<ApiResult<MovieDetailsEntity>> getMovieDetails({
    required int idDetailsMovie,
  });
}
