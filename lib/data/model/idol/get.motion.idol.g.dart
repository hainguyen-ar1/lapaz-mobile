// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get.motion.idol.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMotionIdolResponse _$GetMotionIdolResponseFromJson(
        Map<String, dynamic> json) =>
    GetMotionIdolResponse(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => MotionIdolModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetMotionIdolResponseToJson(
        GetMotionIdolResponse instance) =>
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
