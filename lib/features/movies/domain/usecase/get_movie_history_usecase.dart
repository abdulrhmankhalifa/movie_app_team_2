import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/domain/repository/profile_repository.dart';

import '../entity/movie.dart';

@injectable
class GetMovieHistoryUsecase {
  final ProfileRepository _profileRepository;

  GetMovieHistoryUsecase(this._profileRepository);

  Future<List<MovieEntity>> call(String userId) =>
      _profileRepository.loadOfflineMovies(userId);
}
