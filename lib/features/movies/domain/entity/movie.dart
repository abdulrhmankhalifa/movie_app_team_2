class MovieEntity {
  final int id;
  final String title;
  final double rating;
  final int year;
  final List<String> genres;
  final String backgroundImage;
  final String largeCoverImage;

  MovieEntity({
    required this.id,
    required this.title,
    required this.rating,
    required this.year,
    required this.genres,
    required this.backgroundImage,
    required this.largeCoverImage,
  });
}