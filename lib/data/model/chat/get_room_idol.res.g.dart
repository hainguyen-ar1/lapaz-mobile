// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_room_idol.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetRoomWithTablet _$GetRoomWithTabletFromJson(Map<String, dynamic> json) =>
    GetRoomWithTablet(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => RoomIdol.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$GetRoomWithTabletToJson(GetRoomWithTablet instance) =>
    <String, dynamic>{
      'status': _$StatusResEnumMap[instance.status],
      'data': instance.data,
      'message': instance.message,
    };

const _$StatusResEnumMap = {
  StatusRes.success: 'success',
  StatusRes.error: 'error',
  StatusRes.tokenError: 'tokenError',
  StatusRes.none: 'none',
};

RoomIdol _$RoomIdolFromJson(Map<String, dynamic> json) => RoomIdol(
      id: (json['id'] as num?)?.toInt(),
      roomType: json['room_type'] as String?,
    );

Map<String, dynamic> _$RoomIdolToJson(RoomIdol instance) => <String, dynamic>{
      'id': instance.id,
      'room_type': instance.roomType,
    };
