import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';

import 'motion.idol.model.dart';

part 'send.motion.idol.model.g.dart';

@JsonSerializable()
class SendMotionIdol {
  final StatusRes? status;
  final String? message;
  final MotionIdolModel? data;
  factory SendMotionIdol.fromJson(Map<String, dynamic> json) =>
      _$SendMotionIdolFromJson(json);

  SendMotionIdol({this.status, this.message, this.data});

  Map<String, dynamic> toJson() => _$SendMotionIdolToJson(this);
}
