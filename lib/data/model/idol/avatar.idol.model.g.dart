// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar.idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvatarIdolModel _$AvatarIdolModelFromJson(Map<String, dynamic> json) =>
    AvatarIdolModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      active: json['active'] as bool?,
      vrmDocument: json['vrm_document'] == null
          ? null
          : VrmDocumentModel.fromJson(
              json['vrm_document'] as Map<String, dynamic>),
      imageDocument: json['image_document'] == null
          ? null
          : ImageDocumentModel.fromJson(
              json['image_document'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AvatarIdolModelToJson(AvatarIdolModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'active': instance.active,
      'vrm_document': instance.vrmDocument,
      'image_document': instance.imageDocument,
    };
