class Meta {
  Migration? migration;
  int? apiVersion;
  String? executionTime;

  Meta({this.migration, this.apiVersion, this.executionTime});

  Meta.fromJson(Map<String, dynamic> json) {
    migration = json['migration'] != null
        ? Migration.fromJson(json['migration'])
        : null;
    apiVersion = json['api_version'];
    executionTime = json['execution_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (migration != null) {
      data['migration'] = migration!.toJson();
    }
    data['api_version'] = apiVersion;
    data['execution_time'] = executionTime;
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
    message = json['message'];
    oldBase = json['old_base'];
    newBase = json['new_base'];
    sunset = json['sunset'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['old_base'] = oldBase;
    data['new_base'] = newBase;
    data['sunset'] = sunset;
    return data;
  }
}
