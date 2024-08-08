// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'background.idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BackgroundIdolModel _$BackgroundIdolModelFromJson(Map<String, dynamic> json) =>
    BackgroundIdolModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      active: json['active'] as bool?,
      document: json['document'] == null
          ? null
          : VrmDocumentModel.fromJson(json['document'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BackgroundIdolModelToJson(
        BackgroundIdolModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'active': instance.active,
      'document': instance.document,
    };
