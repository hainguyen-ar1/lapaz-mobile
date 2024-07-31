import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
part 'payment.res.g.dart';

@JsonSerializable()
class PaymentRes {
  final StatusRes? status;
  final String? message;
  final DataPayment? data;
  factory PaymentRes.fromJson(Map<String, dynamic> json) =>
      _$PaymentResFromJson(json);
  PaymentRes({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$PaymentResToJson(this);
}

@JsonSerializable()
class DataPayment {
  final int? id;
  @JsonKey(name: 'total_amount')
  final int? totalAmount;
  @JsonKey(name: 'customer_id')
  final int? customerId;
  @JsonKey(name: 'client_transaction_id')
  final String? clientTransactionId;
  @JsonKey(name: 'server_transaction_id')
  final String? serverTransactionId;
  @JsonKey(name: 'request_meta_data')
  final String? requestMetaData;
  final String? message;
  @JsonKey(name: 'error_code')
  final String? errorCode;
  final String? status;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  factory DataPayment.fromJson(Map<String, dynamic> json) =>
      _$DataPaymentFromJson(json);

  DataPayment(
      {this.id,
      this.totalAmount,
      this.customerId,
      this.clientTransactionId,
      this.serverTransactionId,
      this.requestMetaData,
      this.message,
      this.errorCode,
      this.status,
      this.createdAt,
      this.updatedAt});

  Map<String, dynamic> toJson() => _$DataPaymentToJson(this);
}
