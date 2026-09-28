import 'package:injectable/injectable.dart';

import '../../../network/model/response/movie_details/movie_details_dm.dart';
import '../../data/repository/home_repository/data_sources/offline_data_source/history_offline_data_source.dart';

@injectable
class SaveMovieHistoryUsecase {
  final HistoryOfflineDataSource _historyOfflineDataSource;

  SaveMovieHistoryUsecase(this._historyOfflineDataSource);

  Future<void> call(MovieDM movie, String userId) =>
      _historyOfflineDataSource.saveOfflineMovies(movie, userId);
}
