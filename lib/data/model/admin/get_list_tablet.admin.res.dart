import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/admin/kind_noti.enum.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';

part 'get_list_tablet.admin.res.g.dart';

@JsonSerializable()
class ListTabletAdmin {
  final StatusRes? status;
  final String? message;
  final List<TabletItemAdmin>? data;
  factory ListTabletAdmin.fromJson(Map<String, dynamic> json) =>
      _$ListTabletAdminFromJson(json);

  ListTabletAdmin({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$ListTabletAdminToJson(this);
}


@JsonSerializable()
class GetTabletAdmin {
  final StatusRes? status;
  final String? message;
  final TabletItemAdmin? data;
  factory GetTabletAdmin.fromJson(Map<String, dynamic> json) =>
      _$GetTabletAdminFromJson(json);

  GetTabletAdmin({this.status, this.message, this.data});
  Map<String, dynamic> toJson() => _$GetTabletAdminToJson(this);
}

@JsonSerializable()
class TabletItemAdmin {
  final int? id;
  @JsonKey(name: "number_of_zone")
  final String? numberOfZone;
  final StatusUserFirebase? status;
  final List<NotificationTablet>? notifications;
  @JsonKey(name: "last_notification_kind")
  final NotificationKind? lastNotificationKind;
  @JsonKey(name: "wait_payment")
  final bool? waitPayment;
  @JsonKey(name: "had_guest_time")
  final String? hadGuestTime;
  final ZoneTablet? zone;
  final ZoneTablet? seat;

  factory TabletItemAdmin.fromJson(Map<String, dynamic> json) =>
      _$TabletItemAdminFromJson(json);

  TabletItemAdmin(
      {this.id,
      this.numberOfZone,
      this.status,
      this.notifications,
      this.lastNotificationKind,
      this.waitPayment,
      this.hadGuestTime,
      this.zone,
      this.seat});
  Map<String, dynamic> toJson() => _$TabletItemAdminToJson(this);


  TabletItemAdmin copyWith({
    int? id,
    String? numberOfZone,
    StatusUserFirebase? status,
    List<NotificationTablet>? notifications,
    NotificationKind? lastNotificationKind,
    bool? waitPayment,
    String? hadGuestTime,
    ZoneTablet? zone,
    ZoneTablet? seat,
  }) {
    return TabletItemAdmin(
      id: id ?? this.id,
      numberOfZone: numberOfZone ?? this.numberOfZone,
      status: status ?? this.status,
      notifications: notifications ?? this.notifications,
      lastNotificationKind: lastNotificationKind ?? this.lastNotificationKind,
      waitPayment: waitPayment ?? this.waitPayment,
      hadGuestTime: hadGuestTime ?? this.hadGuestTime,
      zone: zone ?? this.zone,
      seat: seat ?? this.seat,
    );
  }

}

@JsonSerializable()
class ZoneTablet {
  final int? id;
  final String? name;
  factory ZoneTablet.fromJson(Map<String, dynamic> json) =>
      _$ZoneTabletFromJson(json);

  ZoneTablet({this.id, this.name});
  Map<String, dynamic> toJson() => _$ZoneTabletToJson(this);
}

@JsonSerializable()
class NotificationTablet {
  final int? id;
  @JsonKey(name: "notification_content")
  final String? content;
  @JsonKey(name: "notification_type")
  final NotificationKind? kind;
  @JsonKey(name: "notified_at")
  final String? notifiedAt;
  factory NotificationTablet.fromJson(Map<String, dynamic> json) =>
      _$NotificationTabletFromJson(json);

  NotificationTablet({this.id, this.content, this.kind, this.notifiedAt});
  Map<String, dynamic> toJson() => _$NotificationTabletToJson(this);
}
