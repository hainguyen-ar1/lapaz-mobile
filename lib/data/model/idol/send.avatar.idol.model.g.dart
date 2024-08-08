// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send.avatar.idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendAvatarIdol _$SendAvatarIdolFromJson(Map<String, dynamic> json) =>
    SendAvatarIdol(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : AvatarIdolModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendAvatarIdolToJson(SendAvatarIdol instance) =>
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
