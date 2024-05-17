import 'package:json_annotation/json_annotation.dart';
part 'dish.res.g.dart';

@JsonSerializable()
class DishEntities {
  final String? status;
  final String? message;
  final List<CategoryLv1>? categoryLv1;

  DishEntities({this.status, this.message, this.categoryLv1});

  factory DishEntities.fromJson(Map<String, dynamic> json) =>
      _$DishEntitiesFromJson(json);

  Map<String, dynamic> toJson() => _$DishEntitiesToJson(this);
}

@JsonSerializable()
class CategoryLv1 {
  final String? name;
  final List<CategoryLv2>? categoryLv2;

  CategoryLv1({this.name, this.categoryLv2});
  factory CategoryLv1.fromJson(Map<String, dynamic> json) =>
      _$CategoryLv1FromJson(json);
  Map<String, dynamic> toJson() => _$CategoryLv1ToJson(this);
}

@JsonSerializable()
class CategoryLv2 {
  final String? name;
  final List<Dish>? dishs;

  CategoryLv2({this.name, this.dishs});
  factory CategoryLv2.fromJson(Map<String, dynamic> json) =>
      _$CategoryLv2FromJson(json);
  Map<String, dynamic> toJson() => _$CategoryLv2ToJson(this);
}

@JsonSerializable()
class Dish {
  final String? id;
  final String? name;
  final double? price;
  final String? image;

  Dish(
      {required this.id,
      required this.name,
      required this.price,
      required this.image});
  factory Dish.fromJson(Map<String, dynamic> json) => _$DishFromJson(json);
  Map<String, dynamic> toJson() => _$DishToJson(this);
}
