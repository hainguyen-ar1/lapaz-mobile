import 'package:json_annotation/json_annotation.dart';
part 'image.document.model.g.dart';

@JsonSerializable()
class ImageDocumentModel {
  final int? id;
  @JsonKey(name: "url_path")
  final String? urlPath;
  ImageDocumentModel({
    this.id,
    this.urlPath,
  });

  ImageDocumentModel copyWith({
    int? id,
    String? urlPath,
  }) {
    return ImageDocumentModel(
      id: id ?? this.id,
      urlPath: urlPath ?? this.urlPath,
    );
  }

  factory ImageDocumentModel.fromJson(Map<String, dynamic> json) =>
      _$ImageDocumentModelFromJson(json);

  Map<String, dynamic> toJson() => _$ImageDocumentModelToJson(this);
}
