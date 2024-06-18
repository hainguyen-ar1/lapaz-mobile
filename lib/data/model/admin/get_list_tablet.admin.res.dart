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
class TabletItemAdmin {
  final int? id;
  @JsonKey(name: "number_of_zone")
  final String? numberOfZone;
  final StatusUserFirebase? status;
  final List<NotificationTablet>? notifications;
  @JsonKey(name: "last_notification_kind")
  final NotificationKind? lastNotificationKind;
  final ZoneTablet? zone;
  factory TabletItemAdmin.fromJson(Map<String, dynamic> json) =>
      _$TabletItemAdminFromJson(json);

  TabletItemAdmin(
      {this.id,
      this.numberOfZone,
      this.status,
      this.notifications,
      this.lastNotificationKind,
      this.zone});
  Map<String, dynamic> toJson() => _$TabletItemAdminToJson(this);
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
  final String? content;
  final NotificationKind? kind;
  @JsonKey(name: "notified_at")
  final String? notifiedAt;
  factory NotificationTablet.fromJson(Map<String, dynamic> json) =>
      _$NotificationTabletFromJson(json);

  NotificationTablet({this.id, this.content, this.kind, this.notifiedAt});
  Map<String, dynamic> toJson() => _$NotificationTabletToJson(this);
}
