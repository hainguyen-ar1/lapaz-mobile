// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_zone.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetZoneRes _$GetZoneResFromJson(Map<String, dynamic> json) => GetZoneRes(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => GetZoneResData.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
    );

Map<String, dynamic> _$GetZoneResToJson(GetZoneRes instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
      'status': _$StatusResEnumMap[instance.status],
    };

const _$StatusResEnumMap = {
  StatusRes.success: 'success',
  StatusRes.error: 'error',
  StatusRes.tokenError: 'tokenError',
  StatusRes.none: 'none',
};

GetZoneResData _$GetZoneResDataFromJson(Map<String, dynamic> json) =>
    GetZoneResData(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      storeId: (json['store_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GetZoneResDataToJson(GetZoneResData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'store_id': instance.storeId,
    };
