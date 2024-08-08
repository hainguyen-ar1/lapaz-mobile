// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vrm.document.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VrmDocumentModel _$VrmDocumentModelFromJson(Map<String, dynamic> json) =>
    VrmDocumentModel(
      id: (json['id'] as num?)?.toInt(),
      urlPath: json['url_path'] as String?,
    );

Map<String, dynamic> _$VrmDocumentModelToJson(VrmDocumentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url_path': instance.urlPath,
    };
