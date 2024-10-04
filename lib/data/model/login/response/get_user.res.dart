import 'package:json_annotation/json_annotation.dart';

import '../../enum/type_user.login.dart';

part 'get_user.res.g.dart';

@JsonSerializable()
class GetUserResponse {
  final String? status;
  final String? message;
  final UserData? data;
  factory GetUserResponse.fromJson(Map<String, dynamic> json) =>
      _$GetUserResponseFromJson(json);

  GetUserResponse({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$GetUserResponseToJson(this);
}

// "id": 1,
// "login_id": "2432dd17b0",
// "password_digest": "$2a$12$JBtlwIC/1.C36FwXvGl1W.B9ADtDnvaKjc23edIYUReFSleP.Byjq",
// "user_type": "tablet",
// "number_of_zone": "2",
// "table_number": "126",
// "uuid": null,
// "name": null,
// "access_token": null,
// "refresh_token": null,
// "avatar_link": null,
// "store_id": 1,
// "zone_id": 1,
//  "zone": {
//             "name": "zone 4"
//         },
//         "seat": {
//             "name": "42"
//         }
// "created_at": "2024-05-27T07:10:19.374Z",
// "updated_at": "2024-05-27T07:10:19.374Z"
@JsonSerializable()
class UserData {
  final int? id;
  @JsonKey(name: 'login_id')
  final String? loginId;
  @JsonKey(name: 'user_type', unknownEnumValue: TypeUserLogin.talent)
  final TypeUserLogin? userType;
  @JsonKey(name: 'number_of_zone')
  final String? numberOfZone;
  @JsonKey(name: 'table_number')
  final String? tableNumber;
  final String? uuid;
  final String? name;
  @JsonKey(name: 'access_token')
  final String? accessToken;
  @JsonKey(name: 'refresh_token')
  final String? refreshToken;
  @JsonKey(name: 'avatar_link')
  final String? avatarLink;
  @JsonKey(name: 'store_id')
  final int? storeId;
  @JsonKey(name: 'zone_id')
  final int? zoneId;
  final Zone? zone;
  final Seat? seat;
  @JsonKey(name: 'call_room_tablet')
  final CallRoomTablet? callRoomTablet;

  UserData({
    this.id,
    this.loginId,
    this.userType,
    this.numberOfZone,
    this.tableNumber,
    this.uuid,
    this.name,
    this.accessToken,
    this.refreshToken,
    this.avatarLink,
    this.storeId,
    this.zoneId,
    this.seat,
    this.zone,
    this.callRoomTablet,
  });
  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);
  Map<String, dynamic> toJson() => _$UserDataToJson(this);
}

@JsonSerializable()
class Zone {
  final String? name;
  factory Zone.fromJson(Map<String, dynamic> json) => _$ZoneFromJson(json);
  Zone({this.name});
  Map<String, dynamic> toJson() => _$ZoneToJson(this);
}

@JsonSerializable()
class Seat {
  final String? name;
  factory Seat.fromJson(Map<String, dynamic> json) => _$SeatFromJson(json);
  Seat({this.name});
  Map<String, dynamic> toJson() => _$SeatToJson(this);
}

@JsonSerializable()
class CallRoomTablet {
  final int? id;
  factory CallRoomTablet.fromJson(Map<String, dynamic> json) =>
      _$CallRoomTabletFromJson(json);
  CallRoomTablet({required this.id});
  Map<String, dynamic> toJson() => _$CallRoomTabletToJson(this);
}
