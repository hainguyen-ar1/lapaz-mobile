// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send.template.message.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendTemplateMessage _$SendTemplateMessageFromJson(Map<String, dynamic> json) =>
    SendTemplateMessage(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : TemplateMessageModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendTemplateMessageToJson(
        SendTemplateMessage instance) =>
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
