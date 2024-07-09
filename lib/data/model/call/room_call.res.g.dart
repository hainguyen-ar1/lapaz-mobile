// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_call.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RoomCallFirebase _$RoomCallFirebaseFromJson(Map<String, dynamic> json) =>
    RoomCallFirebase(
      agoraUidAdmin: json['agora_uid_admin'] as String?,
      agoraUidIdol: json['agora_uid_talent'] as String?,
      agoraUidTablet: json['agora_uid_tablet'] as String?,
      id: (json['id'] as num?)?.toInt(),
      idol: json['idol'] as String?,
      idolAdmin: json['idol_admin'] as String?,
      listMember: (json['list_member_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      motion: json['motion'] as String?,
      motionAdmin: json['motion_admin'] as String?,
      status: json['status'] as String?,
      userShowVrm: $enumDecodeNullable(
          _$UserControlVrmEnumMap, json['user_control_vrm']),
    );

Map<String, dynamic> _$RoomCallFirebaseToJson(RoomCallFirebase instance) =>
    <String, dynamic>{
      'agora_uid_admin': instance.agoraUidAdmin,
      'agora_uid_talent': instance.agoraUidIdol,
      'agora_uid_tablet': instance.agoraUidTablet,
      'id': instance.id,
      'idol': instance.idol,
      'idol_admin': instance.idolAdmin,
      'list_member_ids': instance.listMember,
      'motion': instance.motion,
      'motion_admin': instance.motionAdmin,
      'status': instance.status,
      'user_control_vrm': _$UserControlVrmEnumMap[instance.userShowVrm],
    };

const _$UserControlVrmEnumMap = {
  UserShowVrm.admin: 'admin',
  UserShowVrm.talent: 'talent',
};
