import 'package:movies_app/core/constants/model_constants.dart';

class MovieDM {
  final int id;
  final String title;
  final String titleEnglish;
  final String titleLong;
  final int year;
  final double rating;
  final int runtime;
  final List<String> genres;
  final String summary;
  final String descriptionFull;
  final String language;
  final String mpaRating;
  final String backgroundImage;
  final String backgroundImageOriginal;
  final String smallCoverImage;
  final String mediumCoverImage;
  final String largeCoverImage;

  MovieDM({
    required this.id,
    required this.title,
    required this.titleEnglish,
    required this.titleLong,
    required this.year,
    required this.rating,
    required this.runtime,
    required this.genres,
    required this.summary,
    required this.descriptionFull,
    required this.language,
    required this.mpaRating,
    required this.backgroundImage,
    required this.backgroundImageOriginal,
    required this.smallCoverImage,
    required this.mediumCoverImage,
    required this.largeCoverImage,
  });

  factory MovieDM.fromJson(Map<String, dynamic> json) {
    return MovieDM(
      id: json[ModelConstants.id] ?? 0,
      title: json[ModelConstants.title] ?? '',
      titleEnglish: json[ModelConstants.titleEnglish] ?? '',
      titleLong: json[ModelConstants.titleLong] ?? '',
      year: json[ModelConstants.year] ?? 0,
      rating: (json[ModelConstants.rating] ?? 0).toDouble(),
      runtime: json[ModelConstants.runtime] ?? 0,
      genres: List<String>.from(json[ModelConstants.genres] ?? []),
      summary: json[ModelConstants.summary] ?? '',
      descriptionFull: json[ModelConstants.descriptionFull] ?? '',
      language: json[ModelConstants.language] ?? '',
      mpaRating: json[ModelConstants.mpaRating] ?? '',
      backgroundImage: json[ModelConstants.backgroundImage] ?? '',
      backgroundImageOriginal:
          json[ModelConstants.backgroundImageOriginal] ?? '',
      smallCoverImage: json[ModelConstants.smallCoverImage] ?? '',
      mediumCoverImage: json[ModelConstants.mediumCoverImage] ?? '',
      largeCoverImage: json[ModelConstants.largeCoverImage] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ModelConstants.id: id,
      ModelConstants.title: title,
      ModelConstants.titleEnglish: titleEnglish,
      ModelConstants.titleLong: titleLong,
      ModelConstants.year: year,
      ModelConstants.rating: rating,
      ModelConstants.runtime: runtime,
      ModelConstants.genres: genres,
      ModelConstants.summary: summary,
      ModelConstants.descriptionFull: descriptionFull,
      ModelConstants.language: language,
      ModelConstants.mpaRating: mpaRating,
      ModelConstants.backgroundImage: backgroundImage,
      ModelConstants.backgroundImageOriginal: backgroundImageOriginal,
      ModelConstants.smallCoverImage: smallCoverImage,
      ModelConstants.mediumCoverImage: mediumCoverImage,
      ModelConstants.largeCoverImage: largeCoverImage,
    };
  }
}
