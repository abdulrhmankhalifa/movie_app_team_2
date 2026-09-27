import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:movies_app/features/movie_detials/domain/entity/movie_details.dart';
import 'package:movies_app/features/movie_detials/domain/usecases/get_movie_details_usecase.dart';

part 'movie_details_state.dart';

@injectable
class MovieDetailsCubit extends Cubit<MovieDetailsState> {
  final GetMovieDetailsUsecase _detailsUsecase;
  MovieDetailsCubit(this._detailsUsecase) : super(MovieDetailsInitial());
  getMovieDetails({required int movieDetailsId}) async {
    emit(MovieDetailsLoading());
    var result = await _detailsUsecase.call(movieDetailsId: movieDetailsId);
    if (result.isSuccess) {
      emit(MovieDetailsSuccess(movieDetailsEntity: result.getData()!));
    } else if (result.isError) {
      emit(MovieDetailsFailure(messageError: result.errorMessage));
    }
  }
}
