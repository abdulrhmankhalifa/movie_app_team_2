import 'package:movies_app/core/constants/model_constants.dart';
import 'package:movies_app/features/network/model/response/suggestion/suggestions_dm.dart';

import '../common/metadata.dart';

class SuggestionsResponse {
  String? status;
  String? statusMessage;
  Data? data;
  Meta? meta;

  SuggestionsResponse({this.status, this.statusMessage, this.data, this.meta});

  SuggestionsResponse.fromJson(Map<String, dynamic> json) {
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
    // ignore: prefer_collection_literals
    final Map<String, dynamic> data = Map<String, dynamic>();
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
