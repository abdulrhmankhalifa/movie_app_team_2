import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/data/mapper/movie_mapper.dart';
import 'package:movies_app/features/movies/data/repository/home_repository/data_sources/remote_data_source/home_remote_data_source.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/features/movies/domain/repository/home_repository.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/movies/movie_response.dart';

@Injectable(as: HomeRepository)
class HomeRepositoryImpl extends HomeRepository {
  final HomeRemoteDataSource _remoteDataSource;
  final MovieMapper _movieMapper;

  HomeRepositoryImpl(this._remoteDataSource, this._movieMapper);

  @override
  Future<ApiResult<List<MovieEntity>>> getMovies() async {
    var response = await _remoteDataSource.getMovies();
    if (response is SuccessApiResult<MovieResponse>) {
      return SuccessApiResult(
        data: _movieMapper.toEntityList(response.data?.data.movies),
      );
    } else {
      return FailureApiResult((response as FailureApiResult).error);
    }
  }
}
