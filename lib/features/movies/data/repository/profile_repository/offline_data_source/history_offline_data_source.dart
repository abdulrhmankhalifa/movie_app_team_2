import '../../../../domain/entity/movie.dart';

abstract class HistoryOfflineDataSource {
  Future<void> saveOfflineMovies(MovieEntity movies, String userId);
  Future<List<MovieEntity>> loadOfflineMovies(String userId);
}
