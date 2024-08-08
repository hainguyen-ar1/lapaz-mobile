import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';

import 'background.idol.model.dart';

part 'send.background.idol.model.g.dart';

@JsonSerializable()
class SendBackgroundIdol {
  final StatusRes? status;
  final String? message;
  final BackgroundIdolModel? data;
  factory SendBackgroundIdol.fromJson(Map<String, dynamic> json) =>
      _$SendBackgroundIdolFromJson(json);

  SendBackgroundIdol({this.status, this.message, this.data});

  Map<String, dynamic> toJson() => _$SendBackgroundIdolToJson(this);
}
