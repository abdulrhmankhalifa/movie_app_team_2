import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movie_detials/domain/entity/movie_details.dart';
import 'package:movies_app/features/movie_detials/domain/repository/movie_details_repository.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';

@injectable
class GetMovieDetailsUsecase {
  final MovieDetailsRepository _movieDetailsRepository;
  GetMovieDetailsUsecase(this._movieDetailsRepository);
  Future<ApiResult<MovieDetailsEntity>> call({required int movieDetailsId}) =>
      _movieDetailsRepository.getMovieDetails(idDetailsMovie: movieDetailsId);
}
