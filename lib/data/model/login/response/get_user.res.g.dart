// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user.res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserResponse _$GetUserResponseFromJson(Map<String, dynamic> json) =>
    GetUserResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : UserData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetUserResponseToJson(GetUserResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

UserData _$UserDataFromJson(Map<String, dynamic> json) => UserData(
      id: (json['id'] as num?)?.toInt(),
      loginId: json['login_id'] as String?,
      userType: $enumDecodeNullable(_$TypeUserLoginEnumMap, json['user_type'],
          unknownValue: TypeUserLogin.talent),
      numberOfZone: json['number_of_zone'] as String?,
      tableNumber: json['table_number'] as String?,
      uuid: json['uuid'] as String?,
      name: json['name'] as String?,
      accessToken: json['access_token'] as String?,
      refreshToken: json['refresh_token'] as String?,
      avatarLink: json['avatar_link'] as String?,
      storeId: (json['store_id'] as num?)?.toInt(),
      zoneId: (json['zone_id'] as num?)?.toInt(),
      seat: json['seat'] == null
          ? null
          : Seat.fromJson(json['seat'] as Map<String, dynamic>),
      zone: json['zone'] == null
          ? null
          : Zone.fromJson(json['zone'] as Map<String, dynamic>),
      callRoomTablet: json['call_room_tablet'] == null
          ? null
          : CallRoomTablet.fromJson(
              json['call_room_tablet'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserDataToJson(UserData instance) => <String, dynamic>{
      'id': instance.id,
      'login_id': instance.loginId,
      'user_type': _$TypeUserLoginEnumMap[instance.userType],
      'number_of_zone': instance.numberOfZone,
      'table_number': instance.tableNumber,
      'uuid': instance.uuid,
      'name': instance.name,
      'access_token': instance.accessToken,
      'refresh_token': instance.refreshToken,
      'avatar_link': instance.avatarLink,
      'store_id': instance.storeId,
      'zone_id': instance.zoneId,
      'zone': instance.zone,
      'seat': instance.seat,
      'call_room_tablet': instance.callRoomTablet,
    };

const _$TypeUserLoginEnumMap = {
  TypeUserLogin.tablet: 'tablet',
  TypeUserLogin.admin: 'admin',
  TypeUserLogin.talent: 'talent',
  TypeUserLogin.kitchen: 'kitchen',
};

Zone _$ZoneFromJson(Map<String, dynamic> json) => Zone(
      name: json['name'] as String?,
    );

Map<String, dynamic> _$ZoneToJson(Zone instance) => <String, dynamic>{
      'name': instance.name,
    };

Seat _$SeatFromJson(Map<String, dynamic> json) => Seat(
      name: json['name'] as String?,
    );

Map<String, dynamic> _$SeatToJson(Seat instance) => <String, dynamic>{
      'name': instance.name,
    };

CallRoomTablet _$CallRoomTabletFromJson(Map<String, dynamic> json) =>
    CallRoomTablet(
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CallRoomTabletToJson(CallRoomTablet instance) =>
    <String, dynamic>{
      'id': instance.id,
    };
