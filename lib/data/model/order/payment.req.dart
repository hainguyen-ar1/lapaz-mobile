import 'package:json_annotation/json_annotation.dart';
part 'payment.req.g.dart';

@JsonSerializable()
class PaymentReq {
  @JsonKey(name: 'total_amount')
  final int totalAmount;
  @JsonKey(name: 'client_transaction_id')
  final String? clientTransactionId;
  @JsonKey(name: 'server_transaction_id')
  final String? serverTransactionId;
  @JsonKey(name: 'request_meta_data')
  final String? requestMetaData;
  final String message;
  @JsonKey(name: 'error_code')
  final String? errorCode;
  final String status;
  factory PaymentReq.fromJson(Map<String, dynamic> json) =>
      _$PaymentReqFromJson(json);

  PaymentReq(
      {required this.totalAmount,
      this.clientTransactionId,
      this.serverTransactionId,
      this.requestMetaData,
      required this.message,
      this.errorCode,
      required this.status});

  Map<String, dynamic> toJson() => _$PaymentReqToJson(this);
}
