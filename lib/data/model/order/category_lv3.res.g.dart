// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_lv3.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryLv3Res _$CategoryLv3ResFromJson(Map<String, dynamic> json) =>
    CategoryLv3Res(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      messages: json['messages'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ItemCateLv3.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoryLv3ResToJson(CategoryLv3Res instance) =>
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

ItemCateLv3 _$ItemCateLv3FromJson(Map<String, dynamic> json) => ItemCateLv3(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
      storeId: (json['store_id'] as num?)?.toInt(),
      serial: json['serial'] as String?,
      janCode: json['jan_code'] as String?,
      genreId: (json['genre_id'] as num?)?.toInt(),
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$ItemCateLv3ToJson(ItemCateLv3 instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'store_id': instance.storeId,
      'serial': instance.serial,
      'jan_code': instance.janCode,
      'genre_id': instance.genreId,
      'imageUrl': instance.imageUrl,
    };
