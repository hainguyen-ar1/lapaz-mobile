// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simp.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SimpRes _$SimpResFromJson(Map<String, dynamic> json) => SimpRes(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      messages: json['messages'] as String?,
    );

Map<String, dynamic> _$SimpResToJson(SimpRes instance) => <String, dynamic>{
      'status': _$StatusResEnumMap[instance.status],
      'message': instance.message,
      'messages': instance.messages,
    };

const _$StatusResEnumMap = {
  StatusRes.success: 'success',
  StatusRes.error: 'error',
  StatusRes.tokenError: 'tokenError',
  StatusRes.none: 'none',
};
