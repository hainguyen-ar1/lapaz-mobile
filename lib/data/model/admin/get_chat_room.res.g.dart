// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_chat_room.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetChatRoomAdminRes _$GetChatRoomAdminResFromJson(Map<String, dynamic> json) =>
    GetChatRoomAdminRes(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DataChatRoomAdmin.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetChatRoomAdminResToJson(
        GetChatRoomAdminRes instance) =>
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

DataChatRoomAdmin _$DataChatRoomAdminFromJson(Map<String, dynamic> json) =>
    DataChatRoomAdmin(
      id: (json['id'] as num?)?.toInt(),
      roomType: $enumDecodeNullable(_$RoomTypeEnumEnumMap, json['room_type']),
      tableId: (json['user_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DataChatRoomAdminToJson(DataChatRoomAdmin instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_type': _$RoomTypeEnumEnumMap[instance.roomType],
      'user_id': instance.tableId,
    };

const _$RoomTypeEnumEnumMap = {
  RoomTypeEnum.chatTalent: 'chatTalent',
  RoomTypeEnum.chatCustomer: 'chatCustomer',
  RoomTypeEnum.chatOperation: 'chatOperation',
  RoomTypeEnum.chatKitchen: 'chatKitchen',
};
