import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/features/movies/domain/usecase/get_movies_usecase.dart';

import 'browse_state.dart';

class BrowseCubit extends Cubit<BrowseState> {
  final GetMoviesUseCase _getMoviesUseCase;

  BrowseCubit(this._getMoviesUseCase) : super(BrowseInitial());

  List<String> _allGenres = [];
  List<dynamic> _allMovies = [];

  Future<void> getMovies() async {
    emit(BrowseLoading());

    final result = await _getMoviesUseCase.call();

    if (result.isSuccess) {
      final movies = result.getData() ?? [];
      _allMovies = movies;

      final uniqueGenres = <String>{};
      for (final movie in movies) {
        for (final genre in movie.genres) {
          final trimmedGenre = genre.trim();
          if (trimmedGenre.isNotEmpty) {
            uniqueGenres.add(trimmedGenre);
          }
        }
      }

      _allGenres = uniqueGenres.toList();
      emit(BrowseSuccess(movies: movies, genres: _allGenres));
      return;
    }

    if (result.isError) {
      emit(BrowseError(result.errorMessage));
    }
  }

  List<dynamic> moviesForGenre(String genre) {
    return _allMovies.where((movie) {
      final normalizedGenre = genre.trim().toLowerCase();
      return movie.genres.any(
        (item) => item.trim().toLowerCase() == normalizedGenre,
      );
    }).toList();
  }
}
