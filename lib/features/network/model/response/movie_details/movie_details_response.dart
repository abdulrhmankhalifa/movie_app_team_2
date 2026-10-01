import 'package:movies_app/core/constants/model_constants.dart';

import '../common/metadata.dart';
import 'movie_details_dm.dart';

class MovieDetailsResponse {
  String? status;
  String? statusMessage;
  Data? data;
  Meta? meta;

  MovieDetailsResponse({this.status, this.statusMessage, this.data, this.meta});

  MovieDetailsResponse.fromJson(Map<String, dynamic> json) {
    status = json[ModelConstants.status];
    statusMessage = json[ModelConstants.statusMessage];
    data = json[ModelConstants.data] != null
        ? Data.fromJson(json[ModelConstants.data])
        : null;
    meta = json[ModelConstants.meta] != null
        ? Meta.fromJson(json[ModelConstants.meta])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data[ModelConstants.status] = status;
    data[ModelConstants.statusMessage] = statusMessage;
    if (this.data != null) {
      data[ModelConstants.data] = this.data!.toJson();
    }
    if (meta != null) {
      data[ModelConstants.meta] = meta!.toJson();
    }
    return data;
  }
}
