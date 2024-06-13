import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';

part 'get_room_idol.res.g.dart';

@JsonSerializable()
class GetRoomWithTablet {
  final StatusRes? status;
  final List<RoomIdol>? data;
  final String? message;
  int get getRoomId =>
      (data != null && data!.isNotEmpty) ? (data![0].id ?? 0) : 0;
  factory GetRoomWithTablet.fromJson(Map<String, dynamic> json) =>
      _$GetRoomWithTabletFromJson(json);
  GetRoomWithTablet({this.status, this.data, this.message});
  Map<String, dynamic> toJson() => _$GetRoomWithTabletToJson(this);
}

@JsonSerializable()
class RoomIdol {
  final int? id;
  @JsonKey(name: 'room_type')
  final String? roomType;
  factory RoomIdol.fromJson(Map<String, dynamic> json) =>
      _$RoomIdolFromJson(json);
  RoomIdol({this.id, this.roomType});
  Map<String, dynamic> toJson() => _$RoomIdolToJson(this);
}
