// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_conversation.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetConversationRes _$GetConversationResFromJson(Map<String, dynamic> json) =>
    GetConversationRes(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ItemConversation.fromJson(e as Map<String, dynamic>))
          .toList(),
      chatRoom: json['chat_room'] == null
          ? null
          : ChatRoom.fromJson(json['chat_room'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetConversationResToJson(GetConversationRes instance) =>
    <String, dynamic>{
      'status': _$StatusResEnumMap[instance.status],
      'message': instance.message,
      'data': instance.data,
      'chat_room': instance.chatRoom,
    };

const _$StatusResEnumMap = {
  StatusRes.success: 'success',
  StatusRes.error: 'error',
  StatusRes.tokenError: 'tokenError',
  StatusRes.none: 'none',
};

ItemConversation _$ItemConversationFromJson(Map<String, dynamic> json) =>
    ItemConversation(
      id: (json['id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      userName: json['user_name'] as String?,
      content: json['content'] as String?,
      createdAt: json['created_at'] as String?,
      messageType:
          $enumDecodeNullable(_$MessageTypeEnumMap, json['message_type']),
      userSendType:
          $enumDecodeNullable(_$TypeUserLoginEnumMap, json['user_send_type']),
      idCompare: json['id_compare'] as String?,
      sendStatus:
          $enumDecodeNullable(_$SendStatusEnumMap, json['sendStatus']) ??
              SendStatus.sent,
      isLocalMessage: json['isLocalMessage'] as bool? ?? false,
      read: json['read'] as bool? ?? false,
      documentsVoice: (json['documents_voice'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      viewers: (json['viewers'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$ItemConversationToJson(ItemConversation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'user_name': instance.userName,
      'content': instance.content,
      'created_at': instance.createdAt,
      'message_type': _$MessageTypeEnumMap[instance.messageType],
      'documents_voice': instance.documentsVoice,
      'user_send_type': _$TypeUserLoginEnumMap[instance.userSendType],
      'id_compare': instance.idCompare,
      'sendStatus': _$SendStatusEnumMap[instance.sendStatus],
      'isLocalMessage': instance.isLocalMessage,
      'read': instance.read,
      'viewers': instance.viewers,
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

const _$SendStatusEnumMap = {
  SendStatus.sending: 'sending',
  SendStatus.sent: 'sent',
  SendStatus.error: 'error',
};

ChatRoom _$ChatRoomFromJson(Map<String, dynamic> json) => ChatRoom(
      id: (json['id'] as num?)?.toInt(),
      roomType: $enumDecodeNullable(_$RoomTypeEnumEnumMap, json['room_type']),
      userId: (json['user_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ChatRoomToJson(ChatRoom instance) => <String, dynamic>{
      'id': instance.id,
      'room_type': _$RoomTypeEnumEnumMap[instance.roomType],
      'user_id': instance.userId,
    };

const _$RoomTypeEnumEnumMap = {
  RoomTypeEnum.chatTalent: 'chatTalent',
  RoomTypeEnum.chatCustomer: 'chatCustomer',
  RoomTypeEnum.chatOperation: 'chatOperation',
  RoomTypeEnum.chatKitchen: 'chatKitchen',
};
