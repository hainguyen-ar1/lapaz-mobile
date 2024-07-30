// {
//     "status": "success",
//     "data": {
//         "id": 57,
//         "name": "Seafood Paella",
//         "price": 90,
//         "quantity": 56,
//         "store_id": 1,
//         "priority": 1,
//         "serial": "57",
//         "jan_code": "2028700294329",
//         "created_at": "2024-07-26T13:41:57.725+09:00",
//         "updated_at": "2024-07-29T11:07:29.187+09:00",
//         "genre_id": 13,
//         "image": null
//     },
//     "message": "Success"
// }
import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/order/category_lv3.res.dart';
part 'search_by_jan.res.g.dart';

@JsonSerializable()
class SearchByJanRes {
  final StatusRes? status;
  final String? message;
  final DataSearchJan? data;
  factory SearchByJanRes.fromJson(Map<String, dynamic> json) =>
      _$SearchByJanResFromJson(json);

  SearchByJanRes({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$SearchByJanResToJson(this);
}

@JsonSerializable()
class DataSearchJan {
  final int? id;
  final String? name;
  final int? price;
  final int? quantity;
  @JsonKey(name: 'store_id')
  final int? storeId;
  final int? priority;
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

  factory DataSearchJan.fromJson(Map<String, dynamic> json) =>
      _$DataSearchJanFromJson(json);

  DataSearchJan(
      {this.id,
      this.name,
      this.price,
      this.quantity,
      this.storeId,
      this.priority,
      this.serial,
      this.janCode,
      this.genreId,
      this.image});
  Map<String, dynamic> toJson() => _$DataSearchJanToJson(this);
}
