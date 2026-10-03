import 'dart:developer';

import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movie_detials/data/mapper/movie_details_mapper.dart';
import 'package:movies_app/features/movie_detials/data/repository/data_source/remote_data_source_details_movie/movie_details_remote_data_source.dart';
import 'package:movies_app/features/movie_detials/domain/entity/movie_details.dart';
import 'package:movies_app/features/movie_detials/domain/repository/movie_details_repository.dart';
import 'package:movies_app/features/network/api_result/api_resulte.dart';
import 'package:movies_app/features/network/model/response/movie_details/movie_details_response.dart';

@Injectable(as: MovieDetailsRepository)
class MovieDetailsRepositoryImp extends MovieDetailsRepository {
  final MovieDetailsRemoteDataSource _remoteMovieDetailsSource;
  final MovieDetailsMapper _detailsMapper;
  MovieDetailsRepositoryImp(
    this._detailsMapper,
    this._remoteMovieDetailsSource,
  );

  @override
  Future<ApiResult<MovieDetailsEntity>> getMovieDetails({
    required int idDetailsMovie,
  }) async {
    var response = await _remoteMovieDetailsSource.getMovieDetails(
      movieDetailsId: idDetailsMovie,
    );
    log(response.getData().toString());
    if (response is SuccessApiResult<MovieDetailsResponse>) {
      var detailMovie = _detailsMapper.toEntity(response.data?.data?.movie);
      log(" runtime${detailMovie.runTime.toString()}");
      return SuccessApiResult(data: detailMovie);
    } else {
      return FailureApiResult((response as FailureApiResult).error);
    }
    // TODO
  }
}
