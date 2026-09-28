import 'package:injectable/injectable.dart';

import '../../../network/model/response/movie_details/movie_details_dm.dart';
import '../../data/repository/home_repository/data_sources/offline_data_source/history_offline_data_source.dart';

@injectable
class GetMovieHistoryUsecase {
  final HistoryOfflineDataSource _historyOfflineDataSource;

  GetMovieHistoryUsecase(this._historyOfflineDataSource);

  Future<List<MovieDM>> call(String userId) =>
      _historyOfflineDataSource.loadOfflineMovies(userId);
}
