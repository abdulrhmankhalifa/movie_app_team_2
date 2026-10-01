import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/features/movies/domain/repository/home_repository.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';

@injectable
class GetMoviesUseCase {
  final HomeRepository _repository;

  GetMoviesUseCase(this._repository);

  Future<ApiResult<List<MovieEntity>>> call() => _repository.getMovies();
}
