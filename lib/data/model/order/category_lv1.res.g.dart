// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_lv1.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryLv1Res _$CategoryLv1ResFromJson(Map<String, dynamic> json) =>
    CategoryLv1Res(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      messages: json['messages'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ItemCateLv1.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoryLv1ResToJson(CategoryLv1Res instance) =>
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

ItemCateLv1 _$ItemCateLv1FromJson(Map<String, dynamic> json) => ItemCateLv1(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      storeId: (json['store_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ItemCateLv1ToJson(ItemCateLv1 instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'store_id': instance.storeId,
    };
