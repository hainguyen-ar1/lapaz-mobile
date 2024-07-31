// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentRes _$PaymentResFromJson(Map<String, dynamic> json) => PaymentRes(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DataPayment.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PaymentResToJson(PaymentRes instance) =>
    <String, dynamic>{
      'status': _$StatusResEnumMap[instance.status],
      'message': instance.message,
      'data': instance.data,
    };

const _$StatusResEnumMap = {
  StatusRes.success: 'success',
  StatusRes.error: 'error',
  StatusRes.tokenError: 'tokenError',
  StatusRes.none: 'none',
};

DataPayment _$DataPaymentFromJson(Map<String, dynamic> json) => DataPayment(
      id: (json['id'] as num?)?.toInt(),
      totalAmount: (json['total_amount'] as num?)?.toInt(),
      customerId: (json['customer_id'] as num?)?.toInt(),
      clientTransactionId: json['client_transaction_id'] as String?,
      serverTransactionId: json['server_transaction_id'] as String?,
      requestMetaData: json['request_meta_data'] as String?,
      message: json['message'] as String?,
      errorCode: json['error_code'] as String?,
      status: json['status'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$DataPaymentToJson(DataPayment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'total_amount': instance.totalAmount,
      'customer_id': instance.customerId,
      'client_transaction_id': instance.clientTransactionId,
      'server_transaction_id': instance.serverTransactionId,
      'request_meta_data': instance.requestMetaData,
      'message': instance.message,
      'error_code': instance.errorCode,
      'status': instance.status,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
