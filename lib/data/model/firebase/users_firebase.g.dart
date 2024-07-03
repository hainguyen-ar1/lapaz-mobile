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
    );

Map<String, dynamic> _$UserFirebaseToJson(UserFirebase instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': _$StatusUserFirebaseEnumMap[instance.status],
      'store': instance.store,
      'user_type': instance.userType,
      'zone': instance.zone,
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
