// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image.document.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImageDocumentModel _$ImageDocumentModelFromJson(Map<String, dynamic> json) =>
    ImageDocumentModel(
      id: (json['id'] as num?)?.toInt(),
      urlPath: json['url_path'] as String?,
    );

Map<String, dynamic> _$ImageDocumentModelToJson(ImageDocumentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url_path': instance.urlPath,
    };
