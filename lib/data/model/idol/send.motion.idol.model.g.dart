// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send.motion.idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendMotionIdol _$SendMotionIdolFromJson(Map<String, dynamic> json) =>
    SendMotionIdol(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : MotionIdolModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendMotionIdolToJson(SendMotionIdol instance) =>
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
