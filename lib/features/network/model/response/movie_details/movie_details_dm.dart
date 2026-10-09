import 'package:movies_app/core/constants/model_constants.dart';
import 'package:movies_app/features/network/model/response/common/torrents.dart';

class Data {
  MovieDM? movie;

  Data({this.movie});

  Data.fromJson(Map<String, dynamic> json) {
    movie = json[ModelConstants.movie] != null
        ? MovieDM.fromJson(json[ModelConstants.movie])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (movie != null) {
      data[ModelConstants.movie] = movie!.toJson();
    }
    return data;
  }
}

class MovieDM {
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
  int? likeCount;
  String? descriptionIntro;
  String? descriptionFull;
  String? ytTrailerCode;
  String? language;
  String? mpaRating;
  String? backgroundImage;
  String? backgroundImageOriginal;
  String? smallCoverImage;
  String? mediumCoverImage;
  String? largeCoverImage;
  List<Torrents>? torrents;
  String? dateUploaded;
  int? dateUploadedUnix;

  MovieDM({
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
    this.likeCount,
    this.descriptionIntro,
    this.descriptionFull,
    this.ytTrailerCode,
    this.language,
    this.mpaRating,
    this.backgroundImage,
    this.backgroundImageOriginal,
    this.smallCoverImage,
    this.mediumCoverImage,
    this.largeCoverImage,
    this.torrents,
    this.dateUploaded,
    this.dateUploadedUnix,
  });

  MovieDM.fromJson(Map<String, dynamic> json) {
    id = json[ModelConstants.id];
    url = json[ModelConstants.url];
    imdbCode = json[ModelConstants.imdbCode];
    title = json[ModelConstants.title];
    titleEnglish = json[ModelConstants.titleEnglish];
    titleLong = json[ModelConstants.titleLong];
    slug = json[ModelConstants.slug];
    year = json[ModelConstants.year];
    rating = (json[ModelConstants.rating] as num?)?.toDouble();
    runtime = json[ModelConstants.runtime] as int? ?? 0;
    // json[ModelConstants.runtime];

    genres = json[ModelConstants.genres] == null
        ? []
        : json[ModelConstants.genres].cast<String>();

    likeCount = json[ModelConstants.likeCount];
    descriptionIntro = json[ModelConstants.descriptionIntro];
    descriptionFull = json[ModelConstants.descriptionFull];
    ytTrailerCode = json[ModelConstants.ytTrailerCode];
    language = json[ModelConstants.language];
    mpaRating = json[ModelConstants.mpaRating];
    backgroundImage = json[ModelConstants.backgroundImage];
    backgroundImageOriginal = json[ModelConstants.backgroundImageOriginal];
    smallCoverImage = json[ModelConstants.smallCoverImage];
    mediumCoverImage = json[ModelConstants.mediumCoverImage];
    largeCoverImage = json[ModelConstants.largeCoverImage];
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
    data[ModelConstants.likeCount] = likeCount;
    data[ModelConstants.descriptionIntro] = descriptionIntro;
    data[ModelConstants.descriptionFull] = descriptionFull;
    data[ModelConstants.ytTrailerCode] = ytTrailerCode;
    data[ModelConstants.language] = language;
    data[ModelConstants.mpaRating] = mpaRating;
    data[ModelConstants.backgroundImage] = backgroundImage;
    data[ModelConstants.backgroundImageOriginal] = backgroundImageOriginal;
    data[ModelConstants.smallCoverImage] = smallCoverImage;
    data[ModelConstants.mediumCoverImage] = mediumCoverImage;
    data[ModelConstants.largeCoverImage] = largeCoverImage;
    if (torrents != null) {
      data[ModelConstants.torrents] = torrents!.map((v) => v.toJson()).toList();
    }
    data[ModelConstants.dateUploaded] = dateUploaded;
    data[ModelConstants.dateUploadedUnix] = dateUploadedUnix;
    return data;
  }
}
