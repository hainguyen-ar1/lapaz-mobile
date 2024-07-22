import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
part 'category_lv1.res.g.dart';

@JsonSerializable()
class CategoryLv1Res {
  final StatusRes? status;
  final String? message;
  final String? messages;
  final List<ItemCateLv1>? data;
  factory CategoryLv1Res.fromJson(Map<String, dynamic> json) =>
      _$CategoryLv1ResFromJson(json);

  CategoryLv1Res({this.status, this.message, this.messages, this.data});

  Map<String, dynamic> toJson() => _$CategoryLv1ResToJson(this);
}

@JsonSerializable()
class ItemCateLv1 {
  final int? id;
  final String? name;
  @JsonKey(name: 'store_id')
  final int? storeId;
  factory ItemCateLv1.fromJson(Map<String, dynamic> json) =>
      _$ItemCateLv1FromJson(json);

  ItemCateLv1({this.id, this.name, this.storeId});

  Map<String, dynamic> toJson() => _$ItemCateLv1ToJson(this);
}
