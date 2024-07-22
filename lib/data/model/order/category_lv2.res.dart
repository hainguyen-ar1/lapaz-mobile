import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
part 'category_lv2.res.g.dart';

@JsonSerializable()
class CategoryLv2Res {
  final StatusRes? status;
  final String? message;
  final String? messages;
  final List<ItemCateLv2>? data;
  factory CategoryLv2Res.fromJson(Map<String, dynamic> json) =>
      _$CategoryLv2ResFromJson(json);
  CategoryLv2Res({this.status, this.message, this.messages, this.data});
  Map<String, dynamic> toJson() => _$CategoryLv2ResToJson(this);
}

@JsonSerializable()
class ItemCateLv2 {
  final int? id;
  final String? name;
  @JsonKey(name: 'genre_id')
  final int? genreId;
  factory ItemCateLv2.fromJson(Map<String, dynamic> json) =>
      _$ItemCateLv2FromJson(json);
  ItemCateLv2({this.id, this.name, this.genreId});
  Map<String, dynamic> toJson() => _$ItemCateLv2ToJson(this);
}
