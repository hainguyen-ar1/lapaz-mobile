// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_call.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinCallRes _$JoinCallResFromJson(Map<String, dynamic> json) => JoinCallRes(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DataJoinCall.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$JoinCallResToJson(JoinCallRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

DataJoinCall _$DataJoinCallFromJson(Map<String, dynamic> json) => DataJoinCall(
      agoraToken: json['agora_token'] as String?,
      channelName: (json['channel_name'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DataJoinCallToJson(DataJoinCall instance) =>
    <String, dynamic>{
      'agora_token': instance.agoraToken,
      'channel_name': instance.channelName,
    };
