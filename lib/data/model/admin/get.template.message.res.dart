import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import '../chat/template.message.model.dart';
part 'get.template.message.res.g.dart';

@JsonSerializable()
class GetTemplateMessage {
  final StatusRes? status;
  final String? message;
  final List<TemplateMessageModel>? data;
  factory GetTemplateMessage.fromJson(Map<String, dynamic> json) =>
      _$GetTemplateMessageFromJson(json);

  GetTemplateMessage({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$GetTemplateMessageToJson(this);
}