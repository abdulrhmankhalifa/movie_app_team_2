class MovieDetailsEntity {
  String title;
  String image;
  String url;
  String summary;
  List<String> genres;
  int year;
  int likeCount;
  num rating;
  int runTime;

  MovieDetailsEntity({
    required this.title,
    required this.image,
    required this.url,
    required this.summary,
    required this.genres,
    required this.year,
    required this.likeCount,
    required this.rating,
    required this.runTime,
  });
}
