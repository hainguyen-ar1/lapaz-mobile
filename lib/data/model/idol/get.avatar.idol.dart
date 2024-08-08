import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';

import 'avatar.idol.model.dart';

part 'get.avatar.idol.g.dart';

@JsonSerializable()
class GetAvatarIdolResponse {
  final StatusRes? status;
  final String? message;
  final List<AvatarIdolModel>? data;
  factory GetAvatarIdolResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAvatarIdolResponseFromJson(json);

  GetAvatarIdolResponse({this.status, this.message, this.data});

  Map<String, dynamic> toJson() => _$GetAvatarIdolResponseToJson(this);
}
