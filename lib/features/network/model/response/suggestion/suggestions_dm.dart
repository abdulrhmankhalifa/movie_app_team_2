import 'package:movies_app/core/constants/model_constants.dart';

import '../common/torrents.dart';

class Data {
  int? movieCount;
  List<SuggestionsDm>? movies;

  Data({this.movieCount, this.movies});

  Data.fromJson(Map<String, dynamic> json) {
    movieCount = json[ModelConstants.movieCount];
    if (json[ModelConstants.movies] != null) {
      movies = <SuggestionsDm>[];
      json[ModelConstants.movies].forEach((v) {
        movies!.add(SuggestionsDm.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data[ModelConstants.movieCount] = movieCount;
    if (movies != null) {
      data[ModelConstants.movies] = movies!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SuggestionsDm {
  int? id;
  String? url;
  String? imdbCode;
  String? title;
  String? titleEnglish;
  String? titleLong;
  String? slug;
  int? year;
  double? rating;
  int? runtime;
  List<String>? genres;
  String? summary;
  String? descriptionFull;
  String? synopsis;
  String? ytTrailerCode;
  String? language;
  String? mpaRating;
  String? backgroundImage;
  String? backgroundImageOriginal;
  String? smallCoverImage;
  String? mediumCoverImage;
  String? state;
  List<Torrents>? torrents;
  String? dateUploaded;
  int? dateUploadedUnix;

  SuggestionsDm({
    this.id,
    this.url,
    this.imdbCode,
    this.title,
    this.titleEnglish,
    this.titleLong,
    this.slug,
    this.year,
    this.rating,
    this.runtime,
    this.genres,
    this.summary,
    this.descriptionFull,
    this.synopsis,
    this.ytTrailerCode,
    this.language,
    this.mpaRating,
    this.backgroundImage,
    this.backgroundImageOriginal,
    this.smallCoverImage,
    this.mediumCoverImage,
    this.state,
    this.torrents,
    this.dateUploaded,
    this.dateUploadedUnix,
  });

  SuggestionsDm.fromJson(Map<String, dynamic> json) {
    id = json[ModelConstants.id];
    url = json[ModelConstants.url];
    imdbCode = json[ModelConstants.imdbCode];
    title = json[ModelConstants.title];
    titleEnglish = json[ModelConstants.titleEnglish];
    titleLong = json[ModelConstants.titleLong];
    slug = json[ModelConstants.slug];
    year = json[ModelConstants.year];
    rating = (json[ModelConstants.rating] as num?)?.toDouble();
    runtime = json[ModelConstants.runtime];
    genres = json[ModelConstants.genres].cast<String>();
    summary = json[ModelConstants.summary];
    descriptionFull = json[ModelConstants.descriptionFull];
    synopsis = json[ModelConstants.synopsis];
    ytTrailerCode = json[ModelConstants.ytTrailerCode];
    language = json[ModelConstants.language];
    mpaRating = json[ModelConstants.mpaRating];
    backgroundImage = json[ModelConstants.backgroundImage];
    backgroundImageOriginal = json[ModelConstants.backgroundImageOriginal];
    smallCoverImage = json[ModelConstants.smallCoverImage];
    mediumCoverImage = json[ModelConstants.mediumCoverImage];
    state = json[ModelConstants.state];
    if (json[ModelConstants.torrents] != null) {
      torrents = <Torrents>[];
      json[ModelConstants.torrents].forEach((v) {
        torrents!.add(Torrents.fromJson(v));
      });
    }
    dateUploaded = json[ModelConstants.dateUploaded];
    dateUploadedUnix = json[ModelConstants.dateUploadedUnix];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data[ModelConstants.id] = id;
    data[ModelConstants.url] = url;
    data[ModelConstants.imdbCode] = imdbCode;
    data[ModelConstants.title] = title;
    data[ModelConstants.titleEnglish] = titleEnglish;
    data[ModelConstants.titleLong] = titleLong;
    data[ModelConstants.slug] = slug;
    data[ModelConstants.year] = year;
    data[ModelConstants.rating] = rating;
    data[ModelConstants.runtime] = runtime;
    data[ModelConstants.genres] = genres;
    data[ModelConstants.summary] = summary;
    data[ModelConstants.descriptionFull] = descriptionFull;
    data[ModelConstants.synopsis] = synopsis;
    data[ModelConstants.ytTrailerCode] = ytTrailerCode;
    data[ModelConstants.language] = language;
    data[ModelConstants.mpaRating] = mpaRating;
    data[ModelConstants.backgroundImage] = backgroundImage;
    data[ModelConstants.backgroundImageOriginal] = backgroundImageOriginal;
    data[ModelConstants.smallCoverImage] = smallCoverImage;
    data[ModelConstants.mediumCoverImage] = mediumCoverImage;
    data[ModelConstants.state] = state;
    if (torrents != null) {
      data[ModelConstants.torrents] = torrents!.map((v) => v.toJson()).toList();
    }
    data[ModelConstants.dateUploaded] = dateUploaded;
    data[ModelConstants.dateUploadedUnix] = dateUploadedUnix;
    return data;
  }
}
