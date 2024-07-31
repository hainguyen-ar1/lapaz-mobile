// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentReq _$PaymentReqFromJson(Map<String, dynamic> json) => PaymentReq(
      totalAmount: (json['total_amount'] as num).toInt(),
      clientTransactionId: json['client_transaction_id'] as String?,
      serverTransactionId: json['server_transaction_id'] as String?,
      requestMetaData: json['request_meta_data'] as String?,
      message: json['message'] as String,
      errorCode: json['error_code'] as String?,
      status: json['status'] as String,
    );

Map<String, dynamic> _$PaymentReqToJson(PaymentReq instance) =>
    <String, dynamic>{
      'total_amount': instance.totalAmount,
      'client_transaction_id': instance.clientTransactionId,
      'server_transaction_id': instance.serverTransactionId,
      'request_meta_data': instance.requestMetaData,
      'message': instance.message,
      'error_code': instance.errorCode,
      'status': instance.status,
    };
