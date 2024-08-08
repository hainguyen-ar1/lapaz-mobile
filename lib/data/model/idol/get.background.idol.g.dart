// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get.background.idol.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetBackgroundIdolResponse _$GetBackgroundIdolResponseFromJson(
        Map<String, dynamic> json) =>
    GetBackgroundIdolResponse(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => BackgroundIdolModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetBackgroundIdolResponseToJson(
        GetBackgroundIdolResponse instance) =>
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
