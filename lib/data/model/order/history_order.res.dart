import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/order/note_square.dart';
import 'package:lapaz/presentation/order/widget/reception/item_order.dart';
part 'history_order.res.g.dart';

@JsonSerializable()
class HistoryOrderRes {
  final StatusRes? status;
  final String? message;
  final DataHistoryOrderRes? data;
  factory HistoryOrderRes.fromJson(Map<String, dynamic> json) =>
      _$HistoryOrderResFromJson(json);
  HistoryOrderRes({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$HistoryOrderResToJson(this);
}

@JsonSerializable()
class DataHistoryOrderRes {
  final List<OrderHistory>? orders;
  final int? total;
  factory DataHistoryOrderRes.fromJson(Map<String, dynamic> json) =>
      _$DataHistoryOrderResFromJson(json);
  DataHistoryOrderRes({this.orders, this.total});
  Map<String, dynamic> toJson() => _$DataHistoryOrderResToJson(this);
}

@JsonSerializable()
class OrderHistory {
  final int? id;
  final int? total;
  @JsonKey(name: "created_at")
  final String? createdAt;
  @JsonKey(name: "ordered_at")
  final String? orderedAt;
  @JsonKey(name: "order_products")
  final List<OrderProduct>? orderProducts;

  factory OrderHistory.fromJson(Map<String, dynamic> json) =>
      _$OrderHistoryFromJson(json);

  OrderHistory(
      {this.id,
      this.total,
      this.createdAt,
      this.orderProducts,
      this.orderedAt});
  Map<String, dynamic> toJson() => _$OrderHistoryToJson(this);
}

@JsonSerializable()
class OrderProduct {
  final int? quantity;
  final int? price;
  final Product? product;
  factory OrderProduct.fromJson(Map<String, dynamic> json) =>
      _$OrderProductFromJson(json);

  OrderProduct({this.quantity, this.price, this.product});
  Map<String, dynamic> toJson() => _$OrderProductToJson(this);
}

@JsonSerializable()
class Product {
  final int? id;
  final String? name;
  final String? image;
  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Product({this.id, this.name, this.image});
  Map<String, dynamic> toJson() => _$ProductToJson(this);
}
