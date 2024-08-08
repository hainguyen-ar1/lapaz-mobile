import 'package:json_annotation/json_annotation.dart';
part 'motion.idol.model.g.dart';

@JsonSerializable()
class MotionIdolModel {
  final int? id;
  @JsonKey(name: "name")
  final String? name;
  MotionIdolModel({
    this.id,
    this.name,
  });

  MotionIdolModel copyWith({
    int? id,
    String? name,
  }) {
    return MotionIdolModel(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  factory MotionIdolModel.fromJson(Map<String, dynamic> json) =>
      _$MotionIdolModelFromJson(json);

  Map<String, dynamic> toJson() => _$MotionIdolModelToJson(this);
}
