import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/network/model/response/movie_details/movie_details_response.dart';
import 'package:movies_app/features/network/model/response/suggestion/suggestions_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

import '../model/response/movies/movie_response.dart';

part 'api_services.g.dart';

@RestApi(baseUrl: 'https://yts.gg/api/v2/')
@injectable
abstract class ApiServices {
  @factoryMethod
  factory ApiServices(Dio dio) = _ApiServices;

  @GET('list_movies.json')
  Future<MovieResponse> getMovies();

  @GET('movie_details.json')
  Future<MovieDetailsResponse> getMovieDetails(@Query('movie_id') int movieId);

  @GET('movie_suggestions.json')
  Future<SuggestionsResponse> getMovieSuggestions(
    @Query('movie_id') int movieId,
  );

  @GET('list_movies.json')
  Future<MovieResponse> searchMovies(@Query('query_term') String query);
}
