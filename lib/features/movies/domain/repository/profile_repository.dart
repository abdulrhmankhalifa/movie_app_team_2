import '../entity/movie.dart';

abstract class ProfileRepository {
  Future<List<MovieEntity>> loadOfflineMovies(String userId);

  Future<void> saveOfflineMovies(MovieEntity movie, String userId);
}
