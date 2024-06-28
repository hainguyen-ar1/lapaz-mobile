import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';

part 'get_room.res.g.dart';

@JsonSerializable()
class GetRoomResponse {
  final StatusRes? status;
  final String? message;
  final List<Room>? data;
  factory GetRoomResponse.fromJson(Map<String, dynamic> json) =>
      _$GetRoomResponseFromJson(json);

  GetRoomResponse({this.status, this.message, this.data});

  Map<String, dynamic> toJson() => _$GetRoomResponseToJson(this);
}

@JsonSerializable()
class Room {
  final int? id;
  @JsonKey(name: 'room_type')
  final RoomTypeEnum? roomType;
  @JsonKey(name: 'new_message')
  final bool? newMessage;
  factory Room.fromJson(Map<String, dynamic> json) => _$RoomFromJson(json);

  Room({this.id, this.roomType, this.newMessage});

  Map<String, dynamic> toJson() => _$RoomToJson(this);
}
