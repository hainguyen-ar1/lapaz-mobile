// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_room.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetRoomResponse _$GetRoomResponseFromJson(Map<String, dynamic> json) =>
    GetRoomResponse(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Room.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetRoomResponseToJson(GetRoomResponse instance) =>
    <String, dynamic>{
      'status': _$StatusResEnumMap[instance.status],
      'message': instance.message,
      'data': instance.data,
    };

const _$StatusResEnumMap = {
  StatusRes.success: 'success',
  StatusRes.error: 'error',
  StatusRes.tokenError: 'tokenError',
  StatusRes.none: 'none',
};

Room _$RoomFromJson(Map<String, dynamic> json) => Room(
      id: (json['id'] as num?)?.toInt(),
      roomType: $enumDecodeNullable(_$RoomTypeEnumEnumMap, json['room_type']),
      newMessage: json['new_message'] as bool?,
    );

Map<String, dynamic> _$RoomToJson(Room instance) => <String, dynamic>{
      'id': instance.id,
      'room_type': _$RoomTypeEnumEnumMap[instance.roomType],
      'new_message': instance.newMessage,
    };

const _$RoomTypeEnumEnumMap = {
  RoomTypeEnum.chatTalent: 'chatTalent',
  RoomTypeEnum.chatCustomer: 'chatCustomer',
  RoomTypeEnum.chatOperation: 'chatOperation',
  RoomTypeEnum.chatKitchen: 'chatKitchen',
};
