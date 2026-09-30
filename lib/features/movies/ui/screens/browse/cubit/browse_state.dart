import 'package:movies_app/features/movies/domain/entity/movie.dart';

abstract class BrowseState {}

class BrowseInitial extends BrowseState {}

class BrowseLoading extends BrowseState {}

class BrowseSuccess extends BrowseState {
  final List<MovieEntity> movies;
  final List<String> genres;

  BrowseSuccess({required this.movies, required this.genres});
}

class BrowseError extends BrowseState {
  final String message;

  BrowseError(this.message);
}
