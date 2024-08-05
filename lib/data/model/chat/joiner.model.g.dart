// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'joiner.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinerModel _$JoinerModelFromJson(Map<String, dynamic> json) => JoinerModel(
      id: (json['id'] as num?)?.toInt(),
      newMessage: json['new_message'] as bool?,
      totalUnreadMessage: (json['total_unread_message'] as num?)?.toInt(),
      type: $enumDecodeNullable(_$TypeUserLoginEnumMap, json['type']),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$JoinerModelToJson(JoinerModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'new_message': instance.newMessage,
      'total_unread_message': instance.totalUnreadMessage,
      'name': instance.name,
      'type': _$TypeUserLoginEnumMap[instance.type],
    };

const _$TypeUserLoginEnumMap = {
  TypeUserLogin.tablet: 'tablet',
  TypeUserLogin.admin: 'admin',
  TypeUserLogin.talent: 'talent',
  TypeUserLogin.kitchen: 'kitchen',
};
