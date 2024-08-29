// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_voice.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendVoidRes _$SendVoidResFromJson(Map<String, dynamic> json) => SendVoidRes(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      messages: json['messages'] as String?,
      data: json['data'] == null
          ? null
          : DataSendVoice.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendVoidResToJson(SendVoidRes instance) =>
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

DataSendVoice _$DataSendVoiceFromJson(Map<String, dynamic> json) =>
    DataSendVoice(
      id: (json['id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      content: json['content'] as String?,
      createdAt: json['created_at'] as String?,
      messageType:
          $enumDecodeNullable(_$MessageTypeEnumMap, json['message_type']),
      read: json['read'] as bool?,
      documentsVoice: (json['documents_voice'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      userSendType:
          $enumDecodeNullable(_$TypeUserLoginEnumMap, json['user_send_type']),
    );

Map<String, dynamic> _$DataSendVoiceToJson(DataSendVoice instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'content': instance.content,
      'created_at': instance.createdAt,
      'message_type': _$MessageTypeEnumMap[instance.messageType],
      'read': instance.read,
      'documents_voice': instance.documentsVoice,
      'user_send_type': _$TypeUserLoginEnumMap[instance.userSendType],
    };

const _$MessageTypeEnumMap = {
  MessageType.text: 'text',
  MessageType.voice: 'voice',
  MessageType.noti: 'noti',
};

const _$TypeUserLoginEnumMap = {
  TypeUserLogin.tablet: 'tablet',
  TypeUserLogin.admin: 'admin',
  TypeUserLogin.talent: 'talent',
  TypeUserLogin.kitchen: 'kitchen',
};
