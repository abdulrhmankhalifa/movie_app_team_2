import 'package:movies_app/core/constants/model_constants.dart';
import 'package:movies_app/features/network/model/response/movies/movie_dm.dart';

class MovieResponse {
  final String status;
  final String statusMessage;
  final MovieData data;

  MovieResponse({
    required this.status,
    required this.statusMessage,
    required this.data,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) {
    return MovieResponse(
      status: json[ModelConstants.status] ?? '',
      statusMessage: json[ModelConstants.statusMessage] ?? '',
      data: MovieData.fromJson(json[ModelConstants.data] ?? {}),
    );
  }
}

class MovieData {
  final int movieCount;
  final int limit;
  final int pageNumber;
  final List<MovieDM> movies;

  MovieData({
    required this.movieCount,
    required this.limit,
    required this.pageNumber,
    required this.movies,
  });

  factory MovieData.fromJson(Map<String, dynamic> json) {
    return MovieData(
      movieCount: json[ModelConstants.movieCount] ?? 0,
      limit: json[ModelConstants.limit] ?? 0,
      pageNumber: json[ModelConstants.pageNumber] ?? 1,
      movies: (json[ModelConstants.movies] as List<dynamic>? ?? [])
          .map((movie) => MovieDM.fromJson(movie as Map<String, dynamic>))
          .toList(),
    );
  }
}
