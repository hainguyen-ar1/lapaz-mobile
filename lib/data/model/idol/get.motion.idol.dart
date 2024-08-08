import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'motion.idol.model.dart';

part 'get.motion.idol.g.dart';

@JsonSerializable()
class GetMotionIdolResponse {
  final StatusRes? status;
  final String? message;
  final List<MotionIdolModel>? data;
  factory GetMotionIdolResponse.fromJson(Map<String, dynamic> json) =>
      _$GetMotionIdolResponseFromJson(json);

  GetMotionIdolResponse({this.status, this.message, this.data});

  Map<String, dynamic> toJson() => _$GetMotionIdolResponseToJson(this);
}
