import 'package:movies_app/features/network/model/response/movie_details/movie_details_dm.dart';

abstract class HistoryOfflineDataSource {
  Future<void> saveOfflineMovies(MovieDM movies, String userId);
  Future<List<MovieDM>> loadOfflineMovies(String userId);
}
