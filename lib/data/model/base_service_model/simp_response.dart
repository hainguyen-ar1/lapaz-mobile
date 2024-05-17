// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:lapaz/data/model/base_service_model/enum_base.dart';

class SimpResponse {
  final String? status;
  final String? message;
  SimpResponse({
    this.status,
    this.message,
  });

  SimpResponse copyWith({
    String? status,
    String? message,
  }) {
    return SimpResponse(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  StatusRes get statusRes =>
      StatusRes.values.firstWhere((element) => element.text == status,
          orElse: () => StatusRes.error);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'message': message,
    };
  }

  factory SimpResponse.fromMap(Map<String, dynamic> map) {
    return SimpResponse(
      status: map['status'] != null ? map['status'] as String : null,
      message: map['message'] != null ? map['message'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory SimpResponse.fromJson(String source) =>
      SimpResponse.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'SimpResponse(status: $status, message: $message)';

  @override
  bool operator ==(covariant SimpResponse other) {
    if (identical(this, other)) return true;

    return other.status == status && other.message == message;
  }

  @override
  int get hashCode => status.hashCode ^ message.hashCode;
}
