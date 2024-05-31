import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';

part 'get_tablet.res.g.dart';

@JsonSerializable()
class GetTabletResponse {
  final StatusRes? status;
  final String? message;
  final List<DataTablet>? data;
  factory GetTabletResponse.fromJson(Map<String, dynamic> json) =>
      _$GetTabletResponseFromJson(json);

  GetTabletResponse({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$GetTabletResponseToJson(this);
}

@JsonSerializable()
class DataTablet {
  final StatusUserFirebase? status;
  final Zone? zone;
  factory DataTablet.fromJson(Map<String, dynamic> json) =>
      _$DataTabletFromJson(json);

  DataTablet({this.status, this.zone});
  Map<String, dynamic> toJson() => _$DataTabletToJson(this);
}

@JsonSerializable()
class Zone {
  final int? id;
  final String? name;
  factory Zone.fromJson(Map<String, dynamic> json) => _$ZoneFromJson(json);

  Zone({this.id, this.name});
  Map<String, dynamic> toJson() => _$ZoneToJson(this);
}
