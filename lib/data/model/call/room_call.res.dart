import 'package:json_annotation/json_annotation.dart';
part 'room_call.res.g.dart';

@JsonSerializable()
class RoomCallFirebase {
  final int? id;
  final String? idol;
  @JsonKey(name: 'idol_admin')
  final String? idolAdmin;
  @JsonKey(name: 'list_member_ids')
  final List<int>? listMember;
  final String? motion;
  @JsonKey(name: 'motion_admin')
  final String? motionAdmin;
  final String? status;

  factory RoomCallFirebase.fromJson(Map<String, dynamic> json) =>
      _$RoomCallFirebaseFromJson(json);

  RoomCallFirebase(
      {this.id,
      this.idol,
      this.idolAdmin,
      this.listMember,
      this.motion,
      this.motionAdmin,
      this.status});

  Map<String, dynamic> toJson() => _$RoomCallFirebaseToJson(this);
}
