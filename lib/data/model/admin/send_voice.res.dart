import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';

import '../chat/get_conversation.res.dart';
part 'send_voice.res.g.dart';

@JsonSerializable()
class SendVoidRes {
  final StatusRes? status;
  final String? message;
  final String? messages;
  final DataSendVoice? data;
  factory SendVoidRes.fromJson(Map<String, dynamic> json) =>
      _$SendVoidResFromJson(json);

  SendVoidRes({this.status, this.message, this.messages, this.data});

  Map<String, dynamic> toJson() => _$SendVoidResToJson(this);
}

@JsonSerializable()
class DataSendVoice {
  final int? id;
  @JsonKey(name: "user_id")
  final int? userId;
  final String? content;
  @JsonKey(name: "created_at")
  final String? createdAt;
  @JsonKey(name: "message_type")
  final MessageType? messageType;
  final bool? read;
  @JsonKey(name: "documents_voice")
  final List<String>? documentsVoice;
  @JsonKey(name: "user_send_type")
  final TypeUserLogin? userSendType;
  factory DataSendVoice.fromJson(Map<String, dynamic> json) =>
      _$DataSendVoiceFromJson(json);

  DataSendVoice(
      {this.id,
      this.userId,
      this.content,
      this.createdAt,
      this.messageType,
      this.read,
      this.documentsVoice,
      this.userSendType});

  Map<String, dynamic> toJson() => _$DataSendVoiceToJson(this);
}
