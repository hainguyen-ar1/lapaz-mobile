// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_square.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoteSquare _$NoteSquareFromJson(Map<String, dynamic> json) => NoteSquare(
      items: (json['items'] as List<dynamic>)
          .map((e) => ItemOrderSquare.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NoteSquareToJson(NoteSquare instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

ItemOrderSquare _$ItemOrderSquareFromJson(Map<String, dynamic> json) =>
    ItemOrderSquare(
      name: json['name'] as String,
      quantity: (json['quantity'] as num).toInt(),
      totalPrice: (json['totalPrice'] as num).toInt(),
    );

Map<String, dynamic> _$ItemOrderSquareToJson(ItemOrderSquare instance) =>
    <String, dynamic>{
      'name': instance.name,
      'quantity': instance.quantity,
      'totalPrice': instance.totalPrice,
    };
