// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_call.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RoomCallFirebase _$RoomCallFirebaseFromJson(Map<String, dynamic> json) =>
    RoomCallFirebase(
      id: (json['id'] as num?)?.toInt(),
      idol: json['idol'] as String?,
      idolAdmin: json['idol_admin'] as String?,
      listMember: (json['list_member_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      motion: json['motion'] as String?,
      motionAdmin: json['motion_admin'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$RoomCallFirebaseToJson(RoomCallFirebase instance) =>
    <String, dynamic>{
      'id': instance.id,
      'idol': instance.idol,
      'idol_admin': instance.idolAdmin,
      'list_member_ids': instance.listMember,
      'motion': instance.motion,
      'motion_admin': instance.motionAdmin,
      'status': instance.status,
    };
