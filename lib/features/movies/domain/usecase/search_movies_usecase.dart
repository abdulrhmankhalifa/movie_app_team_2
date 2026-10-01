import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/features/movies/domain/repository/search_repository.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';

@injectable
class SearchMoviesUseCase {
  final SearchRepository _repository;

  SearchMoviesUseCase(this._repository);

  Future<ApiResult<List<MovieEntity>>> call(String query) =>
      _repository.searchMovies(query);
}
