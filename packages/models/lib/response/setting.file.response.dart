import 'package:json_annotation/json_annotation.dart';
import 'package:models/models.dart';
part 'setting.file.response.g.dart';

@JsonSerializable()
class SettingFileResponse {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'data')
  final List<SettingFileModel>? data;
  @JsonKey(name: 'message')
  final String? message;
  
  factory SettingFileResponse.fromJson(Map<String, dynamic> json) =>
      _$SettingFileResponseFromJson(json);
  SettingFileResponse({
    this.status,
    this.data,
    this.message,
  });
  Map<String, dynamic> toJson() => _$SettingFileResponseToJson(this);

}
