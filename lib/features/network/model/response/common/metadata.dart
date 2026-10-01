import 'package:movies_app/core/constants/model_constants.dart';

class Meta {
  Migration? migration;
  int? apiVersion;
  String? executionTime;

  Meta({this.migration, this.apiVersion, this.executionTime});

  Meta.fromJson(Map<String, dynamic> json) {
    migration = json[ModelConstants.migration] != null
        ? Migration.fromJson(json[ModelConstants.migration])
        : null;
    apiVersion = json[ModelConstants.apiVersion];
    executionTime = json[ModelConstants.executionTime];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (migration != null) {
      data[ModelConstants.migration] = migration!.toJson();
    }
    data[ModelConstants.apiVersion] = apiVersion;
    data[ModelConstants.executionTime] = executionTime;
    return data;
  }
}

class Migration {
  String? message;
  String? oldBase;
  String? newBase;
  String? sunset;

  Migration({this.message, this.oldBase, this.newBase, this.sunset});

  Migration.fromJson(Map<String, dynamic> json) {
    message = json[ModelConstants.message];
    oldBase = json[ModelConstants.oldBase];
    newBase = json[ModelConstants.newBase];
    sunset = json[ModelConstants.sunset];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data[ModelConstants.message] = message;
    data[ModelConstants.oldBase] = oldBase;
    data[ModelConstants.newBase] = newBase;
    data[ModelConstants.sunset] = sunset;
    return data;
  }
}
