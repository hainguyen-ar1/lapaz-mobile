import 'package:json_annotation/json_annotation.dart';
part 'setting.file.model.g.dart';

@JsonSerializable()
class SettingFileModel {
  @JsonKey(name: 'url_path')
  String? path;

  String get name {
    var listSplit = path?.split('/') ?? [];
    if(listSplit.isNotEmpty && listSplit.length > 1) {
      return listSplit.last;
    }
    return '';
  }

  SettingFileModel({
    this.path,
  });
  factory SettingFileModel.fromJson(Map<String, dynamic> json) =>
      _$SettingFileModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$SettingFileModelToJson(this);


  SettingFileModel copyWith({
    String? path,
  }) {
    return SettingFileModel(
      path: path ?? this.path,
    );
  }
}
