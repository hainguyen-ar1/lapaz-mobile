// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_list_tablet.admin.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListTabletAdmin _$ListTabletAdminFromJson(Map<String, dynamic> json) =>
    ListTabletAdmin(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => TabletItemAdmin.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListTabletAdminToJson(ListTabletAdmin instance) =>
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

GetTabletAdmin _$GetTabletAdminFromJson(Map<String, dynamic> json) =>
    GetTabletAdmin(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : TabletItemAdmin.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetTabletAdminToJson(GetTabletAdmin instance) =>
    <String, dynamic>{
      'status': _$StatusResEnumMap[instance.status],
      'message': instance.message,
      'data': instance.data,
    };

TabletItemAdmin _$TabletItemAdminFromJson(Map<String, dynamic> json) =>
    TabletItemAdmin(
      id: (json['id'] as num?)?.toInt(),
      numberOfZone: json['number_of_zone'] as String?,
      status: $enumDecodeNullable(_$StatusUserFirebaseEnumMap, json['status']),
      notifications: (json['notifications'] as List<dynamic>?)
          ?.map((e) => NotificationTablet.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastNotificationKind: $enumDecodeNullable(
          _$NotificationKindEnumMap, json['last_notification_kind']),
      waitPayment: json['wait_payment'] as bool?,
      hadGuestTime: json['had_guest_time'] as String?,
      zone: json['zone'] == null
          ? null
          : ZoneTablet.fromJson(json['zone'] as Map<String, dynamic>),
      seat: json['seat'] == null
          ? null
          : ZoneTablet.fromJson(json['seat'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TabletItemAdminToJson(TabletItemAdmin instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number_of_zone': instance.numberOfZone,
      'status': _$StatusUserFirebaseEnumMap[instance.status],
      'notifications': instance.notifications,
      'last_notification_kind':
          _$NotificationKindEnumMap[instance.lastNotificationKind],
      'wait_payment': instance.waitPayment,
      'had_guest_time': instance.hadGuestTime,
      'zone': instance.zone,
      'seat': instance.seat,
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

ZoneTablet _$ZoneTabletFromJson(Map<String, dynamic> json) => ZoneTablet(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$ZoneTabletToJson(ZoneTablet instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

NotificationTablet _$NotificationTabletFromJson(Map<String, dynamic> json) =>
    NotificationTablet(
      id: (json['id'] as num?)?.toInt(),
      content: json['notification_content'] as String?,
      kind: $enumDecodeNullable(
          _$NotificationKindEnumMap, json['notification_type']),
      notifiedAt: json['notified_at'] as String?,
    );

Map<String, dynamic> _$NotificationTabletToJson(NotificationTablet instance) =>
    <String, dynamic>{
      'id': instance.id,
      'notification_content': instance.content,
      'notification_type': _$NotificationKindEnumMap[instance.kind],
      'notified_at': instance.notifiedAt,
    };
