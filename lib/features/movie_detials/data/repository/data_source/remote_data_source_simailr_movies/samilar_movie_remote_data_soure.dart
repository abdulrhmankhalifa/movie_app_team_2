import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/suggestion/suggestions_response.dart';

abstract class SamilarMovieRemoteDataSoure {
  Future<ApiResult<SuggestionsResponse>> getSuggestionMovies({
    required int movieId,
  });
}
