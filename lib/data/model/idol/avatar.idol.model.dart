import 'package:json_annotation/json_annotation.dart';

import 'image.document.model.dart';
import 'vrm.document.model.dart';
part 'avatar.idol.model.g.dart';

@JsonSerializable()
class AvatarIdolModel {
  final int? id;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "active")
  final bool? active;
  @JsonKey(name: "vrm_document")
  final VrmDocumentModel? vrmDocument;
  @JsonKey(name: "image_document")
  final ImageDocumentModel? imageDocument;
  AvatarIdolModel({
    this.id,
    this.name,
    this.active,
    this.vrmDocument,
    this.imageDocument,
  });

  AvatarIdolModel copyWith({
    int? id,
    String? name,
    bool? active,
    VrmDocumentModel? vrmDocument,
    ImageDocumentModel? imageDocument,
  }) {
    return AvatarIdolModel(
      id: id ?? this.id,
      name: name ?? this.name,
      active: active?? this.active,
      vrmDocument: vrmDocument?? this.vrmDocument,
      imageDocument: imageDocument?? this.imageDocument,
    );
  }

  factory AvatarIdolModel.fromJson(Map<String, dynamic> json) =>
      _$AvatarIdolModelFromJson(json);

  Map<String, dynamic> toJson() => _$AvatarIdolModelToJson(this);
}
