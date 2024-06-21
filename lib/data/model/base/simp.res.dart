import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
part 'simp.res.g.dart';

@JsonSerializable()
class SimpRes {
  final StatusRes? status;
  final String? message;
  final String? messages;
  factory SimpRes.fromJson(Map<String, dynamic> json) =>
      _$SimpResFromJson(json);
  SimpRes({this.status, this.message, this.messages});
  Map<String, dynamic> toJson() => _$SimpResToJson(this);
}
