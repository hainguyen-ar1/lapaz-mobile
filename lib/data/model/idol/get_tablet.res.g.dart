// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_tablet.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetTabletResponse _$GetTabletResponseFromJson(Map<String, dynamic> json) =>
    GetTabletResponse(
      status: $enumDecodeNullable(_$StatusResEnumMap, json['status']),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DataTablet.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetTabletResponseToJson(GetTabletResponse instance) =>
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

DataTablet _$DataTabletFromJson(Map<String, dynamic> json) => DataTablet(
      status: $enumDecodeNullable(_$StatusUserFirebaseEnumMap, json['status']),
      zone: json['zone'] == null
          ? null
          : Zone.fromJson(json['zone'] as Map<String, dynamic>),
      id: (json['id'] as num?)?.toInt(),
      numberOfZone: json['number_of_zone'] as String?,
      seat: json['seat'] == null
          ? null
          : Zone.fromJson(json['seat'] as Map<String, dynamic>),
      hadGuestTime: json['had_guest_time'] as String?,
    );

Map<String, dynamic> _$DataTabletToJson(DataTablet instance) =>
    <String, dynamic>{
      'status': _$StatusUserFirebaseEnumMap[instance.status],
      'id': instance.id,
      'number_of_zone': instance.numberOfZone,
      'seat': instance.seat,
      'zone': instance.zone,
      'had_guest_time': instance.hadGuestTime,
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

Zone _$ZoneFromJson(Map<String, dynamic> json) => Zone(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$ZoneToJson(Zone instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
