import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'background.idol.model.dart';

part 'get.background.idol.g.dart';

@JsonSerializable()
class GetBackgroundIdolResponse {
  final StatusRes? status;
  final String? message;
  final List<BackgroundIdolModel>? data;
  factory GetBackgroundIdolResponse.fromJson(Map<String, dynamic> json) =>
      _$GetBackgroundIdolResponseFromJson(json);

  GetBackgroundIdolResponse({this.status, this.message, this.data});

  Map<String, dynamic> toJson() => _$GetBackgroundIdolResponseToJson(this);
}
