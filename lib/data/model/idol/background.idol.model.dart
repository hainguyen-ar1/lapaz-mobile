import 'package:json_annotation/json_annotation.dart';
import 'vrm.document.model.dart';
part 'background.idol.model.g.dart';

@JsonSerializable()
class BackgroundIdolModel {
  final int? id;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "active")
  final bool? active;
  @JsonKey(name: "document")
  final VrmDocumentModel? document;
  BackgroundIdolModel({
    this.id,
    this.name,
    this.active,
    this.document,
  });

  BackgroundIdolModel copyWith({
    int? id,
    String? name,
    bool? active,
    VrmDocumentModel? document,
  }) {
    return BackgroundIdolModel(
      id: id ?? this.id,
      name: name ?? this.name,
      active: active?? this.active,
      document: document?? this.document,
    );
  }

  factory BackgroundIdolModel.fromJson(Map<String, dynamic> json) =>
      _$BackgroundIdolModelFromJson(json);

  Map<String, dynamic> toJson() => _$BackgroundIdolModelToJson(this);
}
