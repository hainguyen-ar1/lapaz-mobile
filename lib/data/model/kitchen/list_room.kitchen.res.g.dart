// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_room.kitchen.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListRoomKitchenRes _$ListRoomKitchenResFromJson(Map<String, dynamic> json) =>
    ListRoomKitchenRes(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ListRoomKitchenData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ListRoomKitchenResToJson(ListRoomKitchenRes instance) =>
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

ListRoomKitchenData _$ListRoomKitchenDataFromJson(Map<String, dynamic> json) =>
    ListRoomKitchenData(
      id: (json['id'] as num?)?.toInt(),
      numberOfZone: json['number_of_zone'] as String?,
      zone: json['zone'] == null
          ? null
          : Zone.fromJson(json['zone'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ListRoomKitchenDataToJson(
        ListRoomKitchenData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number_of_zone': instance.numberOfZone,
      'zone': instance.zone,
    };

Zone _$ZoneFromJson(Map<String, dynamic> json) => Zone(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$ZoneToJson(Zone instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
