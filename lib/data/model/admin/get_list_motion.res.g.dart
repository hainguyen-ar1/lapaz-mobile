// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_list_motion.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetListMotionResponse _$GetListMotionResponseFromJson(
        Map<String, dynamic> json) =>
    GetListMotionResponse(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DataListMotion.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetListMotionResponseToJson(
        GetListMotionResponse instance) =>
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

DataListMotion _$DataListMotionFromJson(Map<String, dynamic> json) =>
    DataListMotion(
      id: (json['id'] as num?)?.toInt(),
      nameView: json['nameView'] as String?,
      nameMotion: json['nameMotion'] as String?,
    );

Map<String, dynamic> _$DataListMotionToJson(DataListMotion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nameView': instance.nameView,
      'nameMotion': instance.nameMotion,
    };
