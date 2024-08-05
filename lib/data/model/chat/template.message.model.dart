import 'package:json_annotation/json_annotation.dart';

part 'template.message.model.g.dart';

@JsonSerializable()
class TemplateMessageModel {
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'content')
  final String? content;
  factory TemplateMessageModel.fromJson(Map<String, dynamic> json) =>
      _$TemplateMessageModelFromJson(json);

  TemplateMessageModel({
    this.id,
    this.name,
    this.content,
  });
  TemplateMessageModel copyWith({
    int? id,
    String? name,
    String? content,
  }) {
    return TemplateMessageModel(
      id: id ?? this.id,
      name: name ?? this.name,
      content: content ?? this.content,
    );
  }

  Map<String, dynamic> toJson() => _$TemplateMessageModelToJson(this);
}