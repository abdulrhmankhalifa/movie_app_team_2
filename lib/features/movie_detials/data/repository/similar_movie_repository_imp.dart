import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movie_detials/data/mapper/suggestions_mapper.dart';
import 'package:movies_app/features/movie_detials/data/repository/data_source/remote_data_source_simailr_movies/samilar_movie_remote_data_soure.dart';
import 'package:movies_app/features/movie_detials/domain/entity/suggestions.dart';
import 'package:movies_app/features/movie_detials/domain/repository/simailr_movie_repository.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/suggestion/suggestions_response.dart';

@Injectable(as: SimailrMovieRepository)
class SimilarMovieRepositoryImp extends SimailrMovieRepository {
  final SamilarMovieRemoteDataSoure _movieRemoteDataSoure;
  final SuggestionsMapper _suggetionsMapper;
  SimilarMovieRepositoryImp(this._movieRemoteDataSoure, this._suggetionsMapper);
  @override
  Future<ApiResult<List<SuggestionsEntity>>> getSuggestionMovies({
    required int movieID,
  }) async {
    var response = await _movieRemoteDataSoure.getSuggestionMovies(
      movieId: movieID,
    );
    if (response is SuccessApiResult<SuggestionsResponse>) {
      return SuccessApiResult(
        data: _suggetionsMapper.toEntityList(response.data?.data?.movies),
      );
    } else {
      return FailureApiResult((response as FailureApiResult).error);
    }
  }
}
