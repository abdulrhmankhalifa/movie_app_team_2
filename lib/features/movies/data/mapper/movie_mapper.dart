import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movies/domain/entity/movie.dart';
import 'package:movies_app/features/network/model/response/movies/movie_dm.dart';
@injectable
class MovieMapper {
  static MovieEntity toEntity(MovieDM model) {
    return MovieEntity(
      id: model.id,
      title: model.title,
      rating: model.rating,
      year: model.year,
      genres: model.genres,
      backgroundImage: model.backgroundImage,
      largeCoverImage: model.largeCoverImage,
    );
  }
  List<MovieEntity> toEntityList(List<MovieDM>? models){
    return models?.map((e)=>toEntity(e)).toList()??[];
  }
}
