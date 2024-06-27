import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
part 'get_chat_room.res.g.dart';

@JsonSerializable()
class GetChatRoomAdminRes {
  final StatusRes? status;
  final String? message;
  final List<DataChatRoomAdmin>? data;
  factory GetChatRoomAdminRes.fromJson(Map<String, dynamic> json) =>
      _$GetChatRoomAdminResFromJson(json);

  GetChatRoomAdminRes({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$GetChatRoomAdminResToJson(this);
}

@JsonSerializable()
class DataChatRoomAdmin {
  final int? id;
  @JsonKey(name: "room_type")
  final RoomTypeEnum? roomType;
  @JsonKey(name: "user_id")
  final int? tableId;
  factory DataChatRoomAdmin.fromJson(Map<String, dynamic> json) =>
      _$DataChatRoomAdminFromJson(json);

  DataChatRoomAdmin({this.id, this.roomType, this.tableId});
  Map<String, dynamic> toJson() => _$DataChatRoomAdminToJson(this);
}
