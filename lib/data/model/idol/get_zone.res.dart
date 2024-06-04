import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';

part 'get_zone.res.g.dart';

@JsonSerializable()
class GetZoneRes {
  GetZoneRes({
    this.data,
    this.message,
    this.status,
  });
  factory GetZoneRes.fromJson(Map<String, dynamic> json) =>
      _$GetZoneResFromJson(json);

  List<GetZoneResData>? data;
  String? message;
  StatusRes? status;
  Map<String, dynamic> toJson() => _$GetZoneResToJson(this);
}

@JsonSerializable()
class GetZoneResData {
  final int? id;
  final String? name;
  @JsonKey(name: "store_id")
  final int? storeId;

  factory GetZoneResData.fromJson(Map<String, dynamic> json) =>
      _$GetZoneResDataFromJson(json);
  GetZoneResData({this.id, this.name, this.storeId});
  Map<String, dynamic> toJson() => _$GetZoneResDataToJson(this);
}
