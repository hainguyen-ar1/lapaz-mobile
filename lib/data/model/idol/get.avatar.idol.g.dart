// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get.avatar.idol.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAvatarIdolResponse _$GetAvatarIdolResponseFromJson(
        Map<String, dynamic> json) =>
    GetAvatarIdolResponse(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => AvatarIdolModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetAvatarIdolResponseToJson(
        GetAvatarIdolResponse instance) =>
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
