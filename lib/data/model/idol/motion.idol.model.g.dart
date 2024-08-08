// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'motion.idol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MotionIdolModel _$MotionIdolModelFromJson(Map<String, dynamic> json) =>
    MotionIdolModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$MotionIdolModelToJson(MotionIdolModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
