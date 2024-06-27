import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
part 'list_room.kitchen.res.g.dart';

@JsonSerializable()
class ListRoomKitchenRes {
  final StatusRes? status;
  final String? message;
  final ListRoomKitchenData? data;
  factory ListRoomKitchenRes.fromJson(Map<String, dynamic> json) =>
      _$ListRoomKitchenResFromJson(json);

  ListRoomKitchenRes({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$ListRoomKitchenResToJson(this);
}

@JsonSerializable()
class ListRoomKitchenData {
  final int? id;
  @JsonKey(name: 'number_of_zone')
  final String? numberOfZone;
  final Zone? zone;
  factory ListRoomKitchenData.fromJson(Map<String, dynamic> json) =>
      _$ListRoomKitchenDataFromJson(json);

  ListRoomKitchenData({this.id, this.numberOfZone, this.zone});
  Map<String, dynamic> toJson() => _$ListRoomKitchenDataToJson(this);
}

@JsonSerializable()
class Zone {
  final int? id;
  final String? name;
  factory Zone.fromJson(Map<String, dynamic> json) => _$ZoneFromJson(json);
  Zone({this.id, this.name});
  Map<String, dynamic> toJson() => _$ZoneToJson(this);
}
