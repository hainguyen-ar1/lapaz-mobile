import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';

import 'avatar.idol.model.dart';

part 'send.avatar.idol.model.g.dart';

@JsonSerializable()
class SendAvatarIdol {
  final StatusRes? status;
  final String? message;
  final AvatarIdolModel? data;
  factory SendAvatarIdol.fromJson(Map<String, dynamic> json) =>
      _$SendAvatarIdolFromJson(json);

  SendAvatarIdol({this.status, this.message, this.data});

  Map<String, dynamic> toJson() => _$SendAvatarIdolToJson(this);
}
