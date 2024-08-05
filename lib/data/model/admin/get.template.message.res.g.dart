// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get.template.message.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetTemplateMessage _$GetTemplateMessageFromJson(Map<String, dynamic> json) =>
    GetTemplateMessage(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => TemplateMessageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetTemplateMessageToJson(GetTemplateMessage instance) =>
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
