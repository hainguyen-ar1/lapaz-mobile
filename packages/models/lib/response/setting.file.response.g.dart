// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting.file.response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingFileResponse _$SettingFileResponseFromJson(Map<String, dynamic> json) =>
    SettingFileResponse(
      status: json['status'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SettingFileModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SettingFileResponseToJson(
        SettingFileResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'message': instance.message,
    };
