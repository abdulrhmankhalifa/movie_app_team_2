import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/data/repository/profile_repository/offline_data_source/history_offline_data_source.dart';

import '../../../domain/entity/movie.dart';
import '../../../domain/repository/profile_repository.dart';

@Injectable(as: ProfileRepository)
class ProfileRepositoryImpl extends ProfileRepository {
  final HistoryOfflineDataSource _historyOfflineDataSource;

  ProfileRepositoryImpl(this._historyOfflineDataSource);

  @override
  Future<List<MovieEntity>> loadOfflineMovies(String userId) {
    return _historyOfflineDataSource.loadOfflineMovies(userId);
  }

  @override
  Future<void> saveOfflineMovies(MovieEntity movie, String userId) {
    return _historyOfflineDataSource.saveOfflineMovies(movie, userId);
  }
}
