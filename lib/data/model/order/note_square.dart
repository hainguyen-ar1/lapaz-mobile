import 'package:json_annotation/json_annotation.dart';
part 'note_square.g.dart';

@JsonSerializable()
class NoteSquare {
  final List<ItemOrderSquare> items;
  factory NoteSquare.fromJson(Map<String, dynamic> json) =>
      _$NoteSquareFromJson(json);
  NoteSquare({required this.items});
  Map<String, dynamic> toJson() => _$NoteSquareToJson(this);
}

@JsonSerializable()
class ItemOrderSquare {
  final String name;
  final int quantity;
  final int totalPrice;
  factory ItemOrderSquare.fromJson(Map<String, dynamic> json) =>
      _$ItemOrderSquareFromJson(json);
  ItemOrderSquare(
      {required this.name, required this.quantity, required this.totalPrice});
  Map<String, dynamic> toJson() => _$ItemOrderSquareToJson(this);
}
