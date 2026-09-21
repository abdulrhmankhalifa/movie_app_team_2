import 'package:movies_app/features/network/model/response/suggestion/suggestions_dm.dart';

import '../common/metadata.dart';

class SuggestionsResponse {
  String? status;
  String? statusMessage;
  Data? data;
  Meta? meta;

  SuggestionsResponse({this.status, this.statusMessage, this.data, this.meta});

  SuggestionsResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusMessage = json['status_message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    meta = json['@meta'] != null ? Meta.fromJson(json['@meta']) : null;
  }

  Map<String, dynamic> toJson() {
    // ignore: prefer_collection_literals
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = status;
    data['status_message'] = statusMessage;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (meta != null) {
      data['@meta'] = meta!.toJson();
    }
    return data;
  }
}
