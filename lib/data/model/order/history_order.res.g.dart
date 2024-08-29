// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_order.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoryOrderRes _$HistoryOrderResFromJson(Map<String, dynamic> json) =>
    HistoryOrderRes(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DataHistoryOrderRes.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HistoryOrderResToJson(HistoryOrderRes instance) =>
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

DataHistoryOrderRes _$DataHistoryOrderResFromJson(Map<String, dynamic> json) =>
    DataHistoryOrderRes(
      orders: (json['orders'] as List<dynamic>?)
          ?.map((e) => OrderHistory.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DataHistoryOrderResToJson(
        DataHistoryOrderRes instance) =>
    <String, dynamic>{
      'orders': instance.orders,
      'total': instance.total,
    };

OrderHistory _$OrderHistoryFromJson(Map<String, dynamic> json) => OrderHistory(
      id: (json['id'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      orderProducts: (json['order_products'] as List<dynamic>?)
          ?.map((e) => OrderProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
      orderedAt: json['ordered_at'] as String?,
    );

Map<String, dynamic> _$OrderHistoryToJson(OrderHistory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'total': instance.total,
      'created_at': instance.createdAt,
      'ordered_at': instance.orderedAt,
      'order_products': instance.orderProducts,
    };

OrderProduct _$OrderProductFromJson(Map<String, dynamic> json) => OrderProduct(
      quantity: (json['quantity'] as num?)?.toInt(),
      price: (json['price'] as num?)?.toInt(),
      product: json['product'] == null
          ? null
          : Product.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderProductToJson(OrderProduct instance) =>
    <String, dynamic>{
      'quantity': instance.quantity,
      'price': instance.price,
      'product': instance.product,
    };

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };
