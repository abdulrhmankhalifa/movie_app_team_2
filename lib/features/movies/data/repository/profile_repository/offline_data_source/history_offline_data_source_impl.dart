import 'dart:developer';

import 'package:hive_flutter/adapters.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/constants/movies_constants.dart';
import '../../../../domain/entity/movie.dart';
import 'history_offline_data_source.dart';

@Injectable(as: HistoryOfflineDataSource)
class HistoryOfflineDataSourceImpl extends HistoryOfflineDataSource {
  static const String _boxName = ModelMoviesConstants.movies;

  Map<String, dynamic> _movieToMap(MovieEntity movie) {
    return {
      ModelMoviesConstants.id: movie.id,
      ModelMoviesConstants.title: movie.title,
      ModelMoviesConstants.rating: movie.rating,
      ModelMoviesConstants.year: movie.year,
      ModelMoviesConstants.genres: movie.genres,
      ModelMoviesConstants.backgroundImage: movie.backgroundImage,
      ModelMoviesConstants.largeCoverImage: movie.largeCoverImage,
    };
  }

  MovieEntity _mapToMovie(Map map) {
    return MovieEntity(
      id: map[ModelMoviesConstants.id] as int,
      title: map[ModelMoviesConstants.title] as String,
      rating: (map[ModelMoviesConstants.rating] as num).toDouble(),
      year: map[ModelMoviesConstants.year] as int,
      genres:
          (map[ModelMoviesConstants.genres] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      backgroundImage:
          map[ModelMoviesConstants.backgroundImage] as String? ?? '',
      largeCoverImage:
          map[ModelMoviesConstants.largeCoverImage] as String? ?? '',
    );
  }

  @override
  Future<void> saveOfflineMovies(MovieEntity movie, String userId) async {
    var box = await Hive.openBox(_boxName);

    List<dynamic> rawList = box.get(userId, defaultValue: []) ?? [];
    List<Map<String, dynamic>> history = rawList
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
    if (history.any(
      (element) => element[ModelMoviesConstants.id] == movie.id,
    )) {
      history.removeWhere(
        (element) => element[ModelMoviesConstants.id] == movie.id,
      );
    }

    history.insert(0, _movieToMap(movie));

    await box.put(userId, history);

    log('Movie Saved In History');
  }

  @override
  Future<List<MovieEntity>> loadOfflineMovies(String userId) async {
    var box = await Hive.openBox(_boxName);
    List<dynamic> rawList = box.get(userId, defaultValue: []) ?? [];
    return rawList.map((e) => _mapToMovie(Map.from(e as Map))).toList();
  }
}
