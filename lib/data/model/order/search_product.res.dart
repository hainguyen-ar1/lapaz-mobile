import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/order/category_lv3.res.dart';
part 'search_product.res.g.dart';

@JsonSerializable()
class SearchProductRes {
  final StatusRes? status;
  final String? message;
  final String? messages;
  final List<DataSearchPrduct>? data;
  factory SearchProductRes.fromJson(Map<String, dynamic> json) =>
      _$SearchProductResFromJson(json);
  SearchProductRes({this.status, this.message, this.messages, this.data});
  Map<String, dynamic> toJson() => _$SearchProductResToJson(this);
}

@JsonSerializable()
class DataSearchPrduct {
  final int? id;
  final String? name;
  final int? price;
  final int? quantity;
  @JsonKey(name: 'store_id')
  final int? storeId;
  final String? serial;
  @JsonKey(name: 'jan_code')
  final String? janCode;
  @JsonKey(name: 'genre_id')
  final int? genreId;
  final String? image;

  ItemCateLv3 get toItemCateLv3 => ItemCateLv3(
        id: id,
        name: name,
        price: price,
        quantity: quantity,
        storeId: storeId,
        serial: serial,
        janCode: janCode,
        genreId: genreId,
        imageUrl: image,
      );

  factory DataSearchPrduct.fromJson(Map<String, dynamic> json) =>
      _$DataSearchPrductFromJson(json);

  DataSearchPrduct(
      {this.id,
      this.name,
      this.price,
      this.quantity,
      this.storeId,
      this.serial,
      this.janCode,
      this.genreId,
      this.image});

  Map<String, dynamic> toJson() => _$DataSearchPrductToJson(this);
}
