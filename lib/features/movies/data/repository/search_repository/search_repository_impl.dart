import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/data/mapper/movie_mapper.dart';
import 'package:movies_app/features/movies/data/repository/search_repository/data_sources/remote_data_source/search_remote_data_source.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/features/movies/domain/repository/search_repository.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/movies/movie_response.dart';

@Injectable(as: SearchRepository)
class SearchRepositoryImpl extends SearchRepository {
  final SearchRemoteDataSource _remoteDataSource;
  final MovieMapper _movieMapper;

  SearchRepositoryImpl(this._remoteDataSource, this._movieMapper);

  @override
  Future<ApiResult<List<MovieEntity>>> searchMovies(String query) async {
    var response = await _remoteDataSource.searchMovies(query);
    if (response is SuccessApiResult<MovieResponse>) {
      return SuccessApiResult(
        data: _movieMapper.toEntityList(response.data?.data.movies),
      );
    } else {
      return FailureApiResult((response as FailureApiResult).error);
    }
  }
}
