import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/domain/repository/profile_repository.dart';

import '../entity/movie.dart';

@injectable
class SaveMovieHistoryUsecase {
  final ProfileRepository _profileRepository;
  SaveMovieHistoryUsecase(this._profileRepository);
  Future<void> call(MovieEntity movie, String userId) =>
      _profileRepository.saveOfflineMovies(movie, userId);
}
