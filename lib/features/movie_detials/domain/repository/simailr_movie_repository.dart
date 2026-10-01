import 'package:movies_app/features/movie_detials/domain/entity/suggestions.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';

abstract class SimailrMovieRepository {
  Future<ApiResult<List<SuggestionsEntity>>> getSuggestionMovies({
    required int movieID,
  });
}
