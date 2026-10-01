import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movie_detials/domain/entity/suggestions.dart';
import 'package:movies_app/features/movie_detials/domain/repository/simailr_movie_repository.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';

@injectable
class GetSuggetionsMovieUsecase {
  final SimailrMovieRepository _movieRepository;
  GetSuggetionsMovieUsecase(this._movieRepository);
  Future<ApiResult<List<SuggestionsEntity>>> call({required int movieID}) =>
      _movieRepository.getSuggestionMovies(movieID: movieID);
}
