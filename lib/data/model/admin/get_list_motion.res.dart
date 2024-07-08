import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
part 'get_list_motion.res.g.dart';

@JsonSerializable()
class GetListMotionResponse {
  final StatusRes? status;
  final String? message;
  final List<DataListMotion>? data;
  factory GetListMotionResponse.fromJson(Map<String, dynamic> json) =>
      _$GetListMotionResponseFromJson(json);

  GetListMotionResponse(
      { this.status,  this.message,  this.data});
  Map<String, dynamic> toJson() => _$GetListMotionResponseToJson(this);
}

@JsonSerializable()
class DataListMotion {
  final int? id;
  final String? nameView;
  final String? nameMotion;
  factory DataListMotion.fromJson(Map<String, dynamic> json) =>
      _$DataListMotionFromJson(json);

  DataListMotion(
      { this.id,  this.nameView,  this.nameMotion});
  Map<String, dynamic> toJson() => _$DataListMotionToJson(this);
}
