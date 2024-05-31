import 'package:json_annotation/json_annotation.dart';

part 'users_firebase.g.dart';

@JsonSerializable()
class UserFirebase {
  UserFirebase({
    this.id,
    this.status,
    this.store,
    this.userType,
    this.zone,
  });

  factory UserFirebase.fromJson(Map<String, dynamic> json) =>
      _$UserFirebaseFromJson(json);

  final int? id;
  final String? status;
  final String? store;
  @JsonKey(name: 'user_type')
  final String? userType;
  final String? zone;

  Map<String, dynamic> toJson() => _$UserFirebaseToJson(this);
}
