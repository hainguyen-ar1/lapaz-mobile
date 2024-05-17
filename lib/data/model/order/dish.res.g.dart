// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dish.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DishEntities _$DishEntitiesFromJson(Map<String, dynamic> json) => DishEntities(
      status: json['status'] as String?,
      message: json['message'] as String?,
      categoryLv1: (json['categoryLv1'] as List<dynamic>?)
          ?.map((e) => CategoryLv1.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DishEntitiesToJson(DishEntities instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'categoryLv1': instance.categoryLv1,
    };

CategoryLv1 _$CategoryLv1FromJson(Map<String, dynamic> json) => CategoryLv1(
      name: json['name'] as String?,
      categoryLv2: (json['categoryLv2'] as List<dynamic>?)
          ?.map((e) => CategoryLv2.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoryLv1ToJson(CategoryLv1 instance) =>
    <String, dynamic>{
      'name': instance.name,
      'categoryLv2': instance.categoryLv2,
    };

CategoryLv2 _$CategoryLv2FromJson(Map<String, dynamic> json) => CategoryLv2(
      name: json['name'] as String?,
      dishs: (json['dishs'] as List<dynamic>?)
          ?.map((e) => Dish.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoryLv2ToJson(CategoryLv2 instance) =>
    <String, dynamic>{
      'name': instance.name,
      'dishs': instance.dishs,
    };

Dish _$DishFromJson(Map<String, dynamic> json) => Dish(
      id: json['id'] as String?,
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      image: json['image'] as String?,
    );

Map<String, dynamic> _$DishToJson(Dish instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'image': instance.image,
    };
