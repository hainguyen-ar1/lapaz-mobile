// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_text.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendTextRes _$SendTextResFromJson(Map<String, dynamic> json) => SendTextRes(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      messages: json['messages'] as String?,
      data: json['data'] == null
          ? null
          : SendTextData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendTextResToJson(SendTextRes instance) =>
    <String, dynamic>{
      'status': _$StatusResEnumMap[instance.status],
      'message': instance.message,
      'messages': instance.messages,
      'data': instance.data,
    };

const _$StatusResEnumMap = {
  StatusRes.success: 'success',
  StatusRes.error: 'error',
  StatusRes.tokenError: 'tokenError',
  StatusRes.none: 'none',
};

SendTextData _$SendTextDataFromJson(Map<String, dynamic> json) => SendTextData(
      createdAt: json['created_at'] as String?,
      read: json['read'] as bool?,
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SendTextDataToJson(SendTextData instance) =>
    <String, dynamic>{
      'created_at': instance.createdAt,
      'read': instance.read,
      'id': instance.id,
    };
