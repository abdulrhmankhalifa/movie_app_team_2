import 'package:injectable/injectable.dart';
import 'package:movies_app/features/movie_detials/domain/entity/movie_details.dart';
import 'package:movies_app/features/network/model/response/movie_details/movie_details_dm.dart';

@injectable
class MovieDetailsMapper {
  MovieDetailsEntity toEntity(MovieDM? movieDm) {
    return MovieDetailsEntity(
      title: movieDm?.title ?? "",
      image: movieDm?.largeCoverImage ?? "",
      url: movieDm?.url ?? "",
      summary: movieDm?.descriptionFull ?? "",
      genres: movieDm?.genres ?? [],
      year: movieDm?.year ?? 0,
      likeCount: movieDm?.likeCount ?? 0,
      rating: movieDm?.rating ?? 0.0,
      runTime: movieDm?.runtime ?? 0,
    );
  }
}
