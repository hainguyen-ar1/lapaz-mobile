// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_product.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchProductRes _$SearchProductResFromJson(Map<String, dynamic> json) =>
    SearchProductRes(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      messages: json['messages'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DataSearchPrduct.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SearchProductResToJson(SearchProductRes instance) =>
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

DataSearchPrduct _$DataSearchPrductFromJson(Map<String, dynamic> json) =>
    DataSearchPrduct(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
      storeId: (json['store_id'] as num?)?.toInt(),
      serial: json['serial'] as String?,
      janCode: json['jan_code'] as String?,
      genreId: (json['genre_id'] as num?)?.toInt(),
      image: json['image'] as String?,
    );

Map<String, dynamic> _$DataSearchPrductToJson(DataSearchPrduct instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'store_id': instance.storeId,
      'serial': instance.serial,
      'jan_code': instance.janCode,
      'genre_id': instance.genreId,
      'image': instance.image,
    };
