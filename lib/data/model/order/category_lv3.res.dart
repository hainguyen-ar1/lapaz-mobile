import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
part 'category_lv3.res.g.dart';

@JsonSerializable()
class CategoryLv3Res {
  final StatusRes? status;
  final String? message;
  final String? messages;
  final List<ItemCateLv3>? data;
  factory CategoryLv3Res.fromJson(Map<String, dynamic> json) =>
      _$CategoryLv3ResFromJson(json);
  CategoryLv3Res({this.status, this.message, this.messages, this.data});
  Map<String, dynamic> toJson() => _$CategoryLv3ResToJson(this);
}

@JsonSerializable()
class ItemCateLv3 {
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
  @JsonKey(name: 'image')
  final String? imageUrl;
  factory ItemCateLv3.fromJson(Map<String, dynamic> json) =>
      _$ItemCateLv3FromJson(json);
  ItemCateLv3(
      {this.id,
      this.name,
      this.price,
      this.quantity,
      this.storeId,
      this.serial,
      this.janCode,
      this.genreId,
      this.imageUrl});
  Map<String, dynamic> toJson() => _$ItemCateLv3ToJson(this);
}
