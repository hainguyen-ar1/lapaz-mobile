// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template.message.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TemplateMessageModel _$TemplateMessageModelFromJson(
        Map<String, dynamic> json) =>
    TemplateMessageModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      content: json['content'] as String?,
    );

Map<String, dynamic> _$TemplateMessageModelToJson(
        TemplateMessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'content': instance.content,
    };
