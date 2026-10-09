// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:movies_app/features/movie_detials/domain/entity/movie_details.dart';
import 'package:movies_app/features/movie_detials/domain/entity/suggestions.dart';
import 'package:movies_app/features/movie_detials/domain/usecases/get_movie_details_usecase.dart';
import 'package:movies_app/features/movie_detials/domain/usecases/get_suggetions_movie_usecase.dart';

part 'movie_details_state.dart';

@injectable
class MovieDetailsCubit extends Cubit<MovieDetailsState> {
  final GetMovieDetailsUsecase _detailsUsecase;
  final GetSuggetionsMovieUsecase _getSuggetionsMovieUsecase;
  MovieDetailsCubit(this._detailsUsecase, this._getSuggetionsMovieUsecase)
    : super(MovieDetailsInitial());

  Future<void> getMovieDetails({required int movieDetailsId}) async {
    emit(MovieDetailsLoading());
    var result = await _detailsUsecase.call(movieDetailsId: movieDetailsId);
    if (result.isSuccess) {
      emit(MovieDetailsSuccess(movieDetailsEntity: result.getData()!));
    } else if (result.isError) {
      emit(MovieDetailsFailure(messageError: result.errorMessage));
    }
  }

  Future<void> getSuggetionMovies({required int movieID}) async {
    emit(MovieSuggetionsLoading());
    var response = await _getSuggetionsMovieUsecase.call(movieID: movieID);
    if (response.isSuccess) {
      emit(MovieSuggetionsSucess(suggestionsEntity: response.getData()!));
    } else if (response.isError) {
      emit(MovieSuggetionFailure(messageError: response.errorMessage));
    }
  }
}
