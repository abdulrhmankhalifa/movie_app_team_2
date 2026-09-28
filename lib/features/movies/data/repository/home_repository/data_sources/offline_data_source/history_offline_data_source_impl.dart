import 'package:hive_flutter/adapters.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/data/repository/home_repository/data_sources/offline_data_source/history_offline_data_source.dart';
import 'package:movies_app/features/network/model/response/movie_details/movie_details_dm.dart';

@Injectable(as: HistoryOfflineDataSource)
class HistoryOfflineDataSourceImpl extends HistoryOfflineDataSource {
  static const String _boxName = 'movies';
  @override
  Future<void> saveOfflineMovies(MovieDM movie, String userId) async {
    var box = await Hive.openBox<List>(_boxName);

    List<dynamic> rawList = box.get(userId, defaultValue: [])!;
    List<MovieDM> history = rawList.cast<MovieDM>();

    history.removeWhere((item) => item.id == movie.id);

    history.insert(0, movie);

    box.put(userId, history);
    print('Movie Saved In History');
    return;
  }

  @override
  Future<List<MovieDM>> loadOfflineMovies(String userId) async {
    var box = await Hive.openBox<List>(_boxName);
    List<dynamic> rawList = box.get(userId, defaultValue: [])!;
    return rawList.cast<MovieDM>();
  }
}

class MovieHiveAdapter extends TypeAdapter<MovieDM> {
  @override
  MovieDM read(BinaryReader reader) {
    var json = reader.read();
    return MovieDM.fromJson(json);
  }

  @override
  // TODO: implement typeId
  int get typeId => 0;

  @override
  void write(BinaryWriter writer, MovieDM obj) {
    writer.write(obj.toJson());
  }
}
