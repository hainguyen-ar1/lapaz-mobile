import 'package:json_annotation/json_annotation.dart';
part 'start_call.res.g.dart';

@JsonSerializable()
class StartCallRes {
  final String? status;
  final String? message;
  final StartCallData? data;
  factory StartCallRes.fromJson(Map<String, dynamic> json) =>
      _$StartCallResFromJson(json);

  StartCallRes({this.status, this.message, this.data});

  Map<String, dynamic> toJson() => _$StartCallResToJson(this);
}

@JsonSerializable()
class StartCallData {
  @JsonKey(name: 'agora_token')
  final String? agoraToken;
  @JsonKey(name: 'channel_name')
  final int? channelName;

  factory StartCallData.fromJson(Map<String, dynamic> json) =>
      _$StartCallDataFromJson(json);
  StartCallData({this.agoraToken, this.channelName});
  Map<String, dynamic> toJson() => _$StartCallDataToJson(this);
}
