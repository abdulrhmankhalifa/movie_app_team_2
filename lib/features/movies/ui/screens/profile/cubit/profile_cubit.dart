import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/features/movies/domain/usecase/get_movie_history_usecase.dart';

part 'profile_state.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  final GetMovieHistoryUsecase _getMovieHistoryUsecase;

  ProfileCubit(this._getMovieHistoryUsecase) : super(ProfileInitial());

  Future<void> getMovieHistory(String userId) async {
    emit(ProfileHistoryLoading());
    try {
      final movies = await _getMovieHistoryUsecase.call(userId);
      emit(ProfileHistorySuccess(movies));
    } catch (e) {
      emit(ProfileHistoryError(e.toString()));
    }
  }
}
