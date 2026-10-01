import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/network/model/response/movie_details/movie_details_response.dart';
import 'package:movies_app/features/network/model/response/suggestion/suggestions_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

import '../../../core/constants/network_constants.dart';
import '../model/response/movies/movie_response.dart';

part 'api_services.g.dart';

@RestApi(baseUrl: NetworkConstants.baseUrl)
@injectable
abstract class ApiServices {
  @factoryMethod
  factory ApiServices(Dio dio) = _ApiServices;

  @GET(NetworkConstants.getMoviesApi)
  Future<MovieResponse> getMovies();

  @GET(NetworkConstants.getMovieDetailsApi)
  Future<MovieDetailsResponse> getMovieDetails(@Query('movie_id') int movieId);

  @GET(NetworkConstants.getMovieSuggestionsApi)
  Future<SuggestionsResponse> getMovieSuggestions(
    @Query('movie_id') int movieId,
  );

  @GET(NetworkConstants.getMoviesApi)
  Future<MovieResponse> searchMovies(@Query('query_term') String query);
}
