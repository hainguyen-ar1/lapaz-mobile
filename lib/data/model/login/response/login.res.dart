import 'package:json_annotation/json_annotation.dart';

part 'login.res.g.dart';

@JsonSerializable()
class LoginResponse {
  final String? status;
  final String? message;
  final String? token;
  @JsonKey(name: 'user_type')
  final String? userType;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  LoginResponse({this.status, this.token, this.userType, this.message});

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}
