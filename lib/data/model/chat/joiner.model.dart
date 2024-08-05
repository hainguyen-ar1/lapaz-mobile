import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';

part 'joiner.model.g.dart';

@JsonSerializable()
class JoinerModel {
  @JsonKey(name: 'id')
  final int? id;
  @JsonKey(name: 'new_message')
  final bool? newMessage;
  @JsonKey(name: 'total_unread_message')
  final int? totalUnreadMessage;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'type')
  final TypeUserLogin? type;
  factory JoinerModel.fromJson(Map<String, dynamic> json) =>
      _$JoinerModelFromJson(json);

  JoinerModel({
    this.id,
    this.newMessage,
    this.totalUnreadMessage,
    this.type,
    this.name,
  });
  JoinerModel copyWith(
      {int? id,
      bool? newMessage,
      int? totalUnreadMessage,
      TypeUserLogin? type,
      String? name}) {
    return JoinerModel(
      id: id ?? this.id,
      newMessage: newMessage ?? this.newMessage,
      totalUnreadMessage: totalUnreadMessage ?? this.totalUnreadMessage,
      type: type ?? this.type,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toJson() => _$JoinerModelToJson(this);
}
