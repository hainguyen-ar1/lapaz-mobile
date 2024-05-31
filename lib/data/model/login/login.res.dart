// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:lapaz/data/model/base_service_model/enum_base.dart';

class LoginResponse {
  final String? status;
  final String? message;
  final DataLoginRes? data;
  LoginResponse({
    this.status,
    this.message,
    this.data,
  });

  LoginResponse copyWith({
    String? status,
    String? message,
    DataLoginRes? data,
  }) {
    return LoginResponse(
      status: status ?? this.status,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  StatusRes get statusRes =>
      StatusRes.values.firstWhere((element) => element.text == status,
          orElse: () => StatusRes.error);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'message': message,
      'data': data?.toMap(),
    };
  }

  factory LoginResponse.fromMap(Map<String, dynamic> map) {
    return LoginResponse(
      status: map['status'] != null ? map['status'] as String : null,
      message: map['message'] != null ? map['message'] as String : null,
      data: map['data'] != null
          ? DataLoginRes.fromMap(map['data'] as Map<String, dynamic>)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory LoginResponse.fromJson(String source) =>
      LoginResponse.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'LoginResponse(status: $status, message: $message, data: $data)';

  @override
  bool operator ==(covariant LoginResponse other) {
    if (identical(this, other)) return true;

    return other.status == status &&
        other.message == message &&
        other.data == data;
  }

  @override
  int get hashCode => status.hashCode ^ message.hashCode ^ data.hashCode;
}

class DataLoginRes {
  final String? token;
  final String? refresh_token;
  DataLoginRes({
    this.token,
    this.refresh_token,
  });

  DataLoginRes copyWith({
    String? token,
    String? refresh_token,
  }) {
    return DataLoginRes(
      token: token ?? this.token,
      refresh_token: refresh_token ?? this.refresh_token,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'token': token,
      'refresh_token': refresh_token,
    };
  }

  factory DataLoginRes.fromMap(Map<String, dynamic> map) {
    return DataLoginRes(
      token: map['token'] != null ? map['token'] as String : null,
      refresh_token:
          map['refresh_token'] != null ? map['refresh_token'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory DataLoginRes.fromJson(String source) =>
      DataLoginRes.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'DataLoginRes(token: $token, refresh_token: $refresh_token)';

  @override
  bool operator ==(covariant DataLoginRes other) {
    if (identical(this, other)) return true;

    return other.token == token && other.refresh_token == refresh_token;
  }

  @override
  int get hashCode => token.hashCode ^ refresh_token.hashCode;
}
