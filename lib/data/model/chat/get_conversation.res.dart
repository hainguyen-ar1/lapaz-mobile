import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
part 'get_conversation.res.g.dart';

enum MessageType { text, voice, noti }

enum SendStatus { sending, sent, error }

@JsonSerializable()
class GetConversationRes {
  final StatusRes? status;
  final String? message;
  final List<ItemConversation>? data;
  @JsonKey(name: 'chat_room')
  final ChatRoom? chatRoom;
  factory GetConversationRes.fromJson(Map<String, dynamic> json) =>
      _$GetConversationResFromJson(json);

  GetConversationRes({this.status, this.message, this.data, this.chatRoom});

  Map<String, dynamic> toJson() => _$GetConversationResToJson(this);
}

@JsonSerializable()
class ItemConversation {
  final int? id;
  @JsonKey(name: 'user_id')
  final int? userId;
  @JsonKey(name: 'user_name')
  final String? userName;
  final String? content;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'message_type')
  final MessageType? messageType;
  @JsonKey(name: 'documents_voice')
  final List<String>? documentsVoice;
  @JsonKey(name: 'user_send_type')
  final TypeUserLogin? userSendType;
  @JsonKey(name: 'id_compare')
  final String? idCompare;
  @JsonKey(defaultValue: SendStatus.sent)
  final SendStatus? sendStatus;
  @JsonKey(defaultValue: false)
  final bool? isLocalMessage;
  @JsonKey(defaultValue: false)
  final bool? read;
  @JsonKey(name: 'viewers')
  final List<int>? viewers;

  factory ItemConversation.fromJson(Map<String, dynamic> json) =>
      _$ItemConversationFromJson(json);

  ItemConversation(
      {this.id,
      this.userId,
      this.userName,
      this.content,
      this.createdAt,
      this.messageType,
      this.userSendType,
      this.idCompare,
      this.sendStatus,
      this.isLocalMessage,
      this.read,
      this.documentsVoice,
      this.viewers});
  ItemConversation copyWith(
      {int? id,
      int? userId,
      String? content,
      String? userName,
      String? createdAt,
      MessageType? messageType,
      TypeUserLogin? userSendType,
      String? idCompare,
      SendStatus? sendStatus,
      bool? isLocalMessage,
      bool? read,
      List<String>? documentsVoice,
      List<int>? viewers}) {
    return ItemConversation(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      messageType: messageType ?? this.messageType,
      userSendType: userSendType ?? this.userSendType,
      idCompare: idCompare ?? this.idCompare,
      sendStatus: sendStatus ?? this.sendStatus,
      isLocalMessage: isLocalMessage ?? this.isLocalMessage,
      read: read ?? this.read,
      documentsVoice: documentsVoice ?? this.documentsVoice,
      viewers: viewers ?? this.viewers,
    );
  }

  Map<String, dynamic> toJson() => _$ItemConversationToJson(this);
}

@JsonSerializable()
class ChatRoom {
  final int? id;
  @JsonKey(name: 'room_type')
  final RoomTypeEnum? roomType;
  @JsonKey(name: 'user_id')
  final int? userId;
  factory ChatRoom.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomFromJson(json);
  ChatRoom({this.id, this.roomType, this.userId});
  Map<String, dynamic> toJson() => _$ChatRoomToJson(this);
}
