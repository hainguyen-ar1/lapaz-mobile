import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
part 'room_call.res.g.dart';

@JsonSerializable()
class RoomCallFirebase {
  @JsonKey(name: 'agora_uid_admin')
  final String? agoraUidAdmin;
  @JsonKey(name: 'agora_uid_talent')
  final String? agoraUidIdol;
  @JsonKey(name: 'agora_uid_tablet')
  final String? agoraUidTablet;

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
  @JsonKey(name: 'user_control_vrm')
  final UserShowVrm? userShowVrm;

  factory RoomCallFirebase.fromJson(Map<String, dynamic> json) =>
      _$RoomCallFirebaseFromJson(json);

  RoomCallFirebase(
      {this.agoraUidAdmin,
      this.agoraUidIdol,
      this.agoraUidTablet,
      this.id,
      this.idol,
      this.idolAdmin,
      this.listMember,
      this.motion,
      this.motionAdmin,
      this.status,
      this.userShowVrm});

  Map<String, dynamic> toJson() => _$RoomCallFirebaseToJson(this);
}
