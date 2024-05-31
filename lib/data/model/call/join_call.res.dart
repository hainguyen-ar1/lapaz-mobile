import 'package:json_annotation/json_annotation.dart';
part 'join_call.res.g.dart';

@JsonSerializable()
class JoinCallRes {
  final String? status;
  final String? message;
  final DataJoinCall? data;
  factory JoinCallRes.fromJson(Map<String, dynamic> json) =>
      _$JoinCallResFromJson(json);
  JoinCallRes({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$JoinCallResToJson(this);
}

@JsonSerializable()
class DataJoinCall {
  @JsonKey(name: 'agora_token')
  final String? agoraToken;
  @JsonKey(name: 'channel_name')
  final int? channelName;

  factory DataJoinCall.fromJson(Map<String, dynamic> json) =>
      _$DataJoinCallFromJson(json);
  DataJoinCall({this.agoraToken, this.channelName});
  Map<String, dynamic> toJson() => _$DataJoinCallToJson(this);
}
