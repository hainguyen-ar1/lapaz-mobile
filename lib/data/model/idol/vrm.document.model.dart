import 'package:json_annotation/json_annotation.dart';
part 'vrm.document.model.g.dart';

@JsonSerializable()
class VrmDocumentModel {
  final int? id;
  @JsonKey(name: "url_path")
  final String? urlPath;
  VrmDocumentModel({
    this.id,
    this.urlPath,
  });

  VrmDocumentModel copyWith({
    int? id,
    String? urlPath,
  }) {
    return VrmDocumentModel(
      id: id ?? this.id,
      urlPath: urlPath ?? this.urlPath,
    );
  }

  factory VrmDocumentModel.fromJson(Map<String, dynamic> json) =>
      _$VrmDocumentModelFromJson(json);

  Map<String, dynamic> toJson() => _$VrmDocumentModelToJson(this);
}
