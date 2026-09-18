import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/domain/usecase/get_movies_usecase.dart';
import 'package:movies_app/features/movies/ui/screens/home/cubit/home_state.dart';
import 'package:movies_app/features/network/api_resulte.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetMoviesUseCase _getMoviesUseCase;

  HomeCubit(this._getMoviesUseCase) : super(HomeInitial());

  void getMovies() async {
    emit(HomeLoading());
    var result = await _getMoviesUseCase.call();
    if (result.isSuccess) {
      emit(HomeSuccess(result.getData()!));
    } else if (result.isError) {
      emit(HomeError(result.errorMessage));
    }
  }
}
