import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/domain/usecase/search_movies_usecase.dart';
import 'package:movies_app/features/movies/ui/screens/search/cubit/search_state.dart';

@injectable
class SearchCubit extends Cubit<SearchState> {
  final SearchMoviesUseCase _searchMoviesUseCase;
  Timer? _debounceTimer;
  int _currentSearchId = 0;

  SearchCubit(this._searchMoviesUseCase) : super(SearchInitial());

  void search(String query) {
    _debounceTimer?.cancel();
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      _currentSearchId++;
      emit(SearchInitial());
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      final searchId = ++_currentSearchId;
      emit(SearchLoading());
      final result = await _searchMoviesUseCase.call(trimmedQuery);
      if (searchId != _currentSearchId) return;

      if (result.isSuccess) {
        emit(SearchSuccess(result.getData() ?? []));
      } else if (result.isError) {
        emit(SearchError(result.errorMessage));
      }
    });
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}
