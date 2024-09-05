// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_firebase.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserFirebase _$UserFirebaseFromJson(Map<String, dynamic> json) => UserFirebase(
      id: (json['id'] as num?)?.toInt(),
      status: $enumDecodeNullable(_$StatusUserFirebaseEnumMap, json['status']),
      store: json['store'] as String?,
      userType: json['user_type'] as String?,
      zone: json['zone'] as String?,
      lastNotificationKind: $enumDecodeNullable(
          _$NotificationKindEnumMap, json['last_notification_kind'],
          unknownValue: NotificationKind.none),
      waitPayment: json['wait_payment'] as bool?,
      paymentRequest: (json['payment_request'] as num?)?.toInt(),
      lastOrderId: (json['last_order_id'] as num?)?.toInt(),
      orderProductChangeId: (json['order_product_change_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UserFirebaseToJson(UserFirebase instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': _$StatusUserFirebaseEnumMap[instance.status],
      'store': instance.store,
      'user_type': instance.userType,
      'zone': instance.zone,
      'last_notification_kind':
          _$NotificationKindEnumMap[instance.lastNotificationKind],
      'wait_payment': instance.waitPayment,
      'payment_request': instance.paymentRequest,
      'last_order_id': instance.lastOrderId,
      'order_product_change_id': instance.orderProductChangeId,
    };

const _$StatusUserFirebaseEnumMap = {
  StatusUserFirebase.available: 'available',
  StatusUserFirebase.waiting: 'waiting',
  StatusUserFirebase.surving: 'surving',
  StatusUserFirebase.finished: 'finished',
  StatusUserFirebase.dontDistrub: 'dontDistrub',
  StatusUserFirebase.hadGuest: 'hadGuest',
  StatusUserFirebase.none: 'none',
};

const _$NotificationKindEnumMap = {
  NotificationKind.orderFood: 'orderFood',
  NotificationKind.staff: 'staff',
  NotificationKind.report: 'report',
  NotificationKind.none: 'none',
};
