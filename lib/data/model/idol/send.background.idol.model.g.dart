// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send.background.idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendBackgroundIdol _$SendBackgroundIdolFromJson(Map<String, dynamic> json) =>
    SendBackgroundIdol(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : BackgroundIdolModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendBackgroundIdolToJson(SendBackgroundIdol instance) =>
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
