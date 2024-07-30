// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_by_jan.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchByJanRes _$SearchByJanResFromJson(Map<String, dynamic> json) =>
    SearchByJanRes(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DataSearchJan.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SearchByJanResToJson(SearchByJanRes instance) =>
    <String, dynamic>{
      'status': _$StatusResEnumMap[instance.status],
      'message': instance.message,
      'data': instance.data,
    };

const _$StatusResEnumMap = {
  StatusRes.success: 'success',
  StatusRes.error: 'error',
  StatusRes.tokenError: 'tokenError',
  StatusRes.none: 'none',
};

DataSearchJan _$DataSearchJanFromJson(Map<String, dynamic> json) =>
    DataSearchJan(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
      storeId: (json['store_id'] as num?)?.toInt(),
      priority: (json['priority'] as num?)?.toInt(),
      serial: json['serial'] as String?,
      janCode: json['jan_code'] as String?,
      genreId: (json['genre_id'] as num?)?.toInt(),
      image: json['image'] as String?,
    );

Map<String, dynamic> _$DataSearchJanToJson(DataSearchJan instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'store_id': instance.storeId,
      'priority': instance.priority,
      'serial': instance.serial,
      'jan_code': instance.janCode,
      'genre_id': instance.genreId,
      'image': instance.image,
    };
