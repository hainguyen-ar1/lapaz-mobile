import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
part 'send_text.res.g.dart';

@JsonSerializable()
class SendTextRes {
  final StatusRes? status;
  final String? message;
  final String? messages;
  final SendTextData? data;
  factory SendTextRes.fromJson(Map<String, dynamic> json) =>
      _$SendTextResFromJson(json);
  SendTextRes({this.status, this.message, this.messages, this.data});
  Map<String, dynamic> toJson() => _$SendTextResToJson(this);
}

@JsonSerializable()
class SendTextData {
  @JsonKey(name: "created_at")
  final String? createdAt;
  final bool? read;
  final int? id;
  factory SendTextData.fromJson(Map<String, dynamic> json) =>
      _$SendTextDataFromJson(json);
  SendTextData({this.createdAt, this.read, this.id});
  Map<String, dynamic> toJson() => _$SendTextDataToJson(this);
}
