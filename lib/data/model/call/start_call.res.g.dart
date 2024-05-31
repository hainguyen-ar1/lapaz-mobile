// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_call.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartCallRes _$StartCallResFromJson(Map<String, dynamic> json) => StartCallRes(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : StartCallData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StartCallResToJson(StartCallRes instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

StartCallData _$StartCallDataFromJson(Map<String, dynamic> json) =>
    StartCallData(
      agoraToken: json['agora_token'] as String?,
      channelName: (json['channel_name'] as num?)?.toInt(),
    );

Map<String, dynamic> _$StartCallDataToJson(StartCallData instance) =>
    <String, dynamic>{
      'agora_token': instance.agoraToken,
      'channel_name': instance.channelName,
    };
