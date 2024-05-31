// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SimpError {
  final String? status;
  final String? message;
  SimpError({
    this.status,
    this.message,
  });

  SimpError copyWith({
    String? status,
    String? message,
  }) {
    return SimpError(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'message': message,
    };
  }

  factory SimpError.fromMap(Map<String, dynamic> map) {
    return SimpError(
      status: map['status'] != null ? map['status'] as String : null,
      message: map['message'] != null ? map['message'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory SimpError.fromJson(String source) =>
      SimpError.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'SimpError(status: $status, message: $message)';

  @override
  bool operator ==(covariant SimpError other) {
    if (identical(this, other)) return true;

    return other.status == status && other.message == message;
  }

  @override
  int get hashCode => status.hashCode ^ message.hashCode;
}
