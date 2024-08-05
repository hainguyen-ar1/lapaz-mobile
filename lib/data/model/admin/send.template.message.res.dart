import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import '../chat/template.message.model.dart';
part 'send.template.message.res.g.dart';

@JsonSerializable()
class SendTemplateMessage {
  final StatusRes? status;
  final String? message;
  final TemplateMessageModel? data;
  factory SendTemplateMessage.fromJson(Map<String, dynamic> json) =>
      _$SendTemplateMessageFromJson(json);

  SendTemplateMessage({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$SendTemplateMessageToJson(this);
}