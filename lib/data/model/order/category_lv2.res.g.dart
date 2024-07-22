// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_lv2.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryLv2Res _$CategoryLv2ResFromJson(Map<String, dynamic> json) =>
    CategoryLv2Res(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      messages: json['messages'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ItemCateLv2.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoryLv2ResToJson(CategoryLv2Res instance) =>
    <String, dynamic>{
      'status': _$StatusResEnumMap[instance.status],
      'message': instance.message,
      'messages': instance.messages,
      'data': instance.data,
    };

const _$StatusResEnumMap = {
  StatusRes.success: 'success',
  StatusRes.error: 'error',
  StatusRes.tokenError: 'tokenError',
  StatusRes.none: 'none',
};

ItemCateLv2 _$ItemCateLv2FromJson(Map<String, dynamic> json) => ItemCateLv2(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      genreId: (json['genre_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ItemCateLv2ToJson(ItemCateLv2 instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'genre_id': instance.genreId,
    };
