import 'dart:developer';

import 'package:hive_flutter/adapters.dart';
import 'package:injectable/injectable.dart';

import '../../../../domain/entity/movie.dart';
import 'history_offline_data_source.dart';

@Injectable(as: HistoryOfflineDataSource)
class HistoryOfflineDataSourceImpl extends HistoryOfflineDataSource {
  static const String _boxName = 'movies';

  Map<String, dynamic> _movieToMap(MovieEntity movie) {
    return {
      'id': movie.id,
      'title': movie.title,
      'rating': movie.rating,
      'year': movie.year,
      'genres': movie.genres,
      'background_image': movie.backgroundImage,
      'large_cover_image': movie.largeCoverImage,
    };
  }

  MovieEntity _mapToMovie(Map map) {
    return MovieEntity(
      id: map['id'] as int,
      title: map['title'] as String,
      rating: (map['rating'] as num).toDouble(),
      year: map['year'] as int,
      genres: (map['genres'] as List?)?.map((e) => e.toString()).toList() ?? [],
      backgroundImage: map['background_image'] as String? ?? '',
      largeCoverImage: map['large_cover_image'] as String? ?? '',
    );
  }

  @override
  Future<void> saveOfflineMovies(MovieEntity movie, String userId) async {
    var box = await Hive.openBox(_boxName);

    List<dynamic> rawList = box.get(userId, defaultValue: []) ?? [];
    List<Map<String, dynamic>> history = rawList
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
    if (history.any((element) => element['id'] == movie.id)) {
      history.removeWhere((element) => element['id'] == movie.id);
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
