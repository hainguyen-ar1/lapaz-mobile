import 'package:json_annotation/json_annotation.dart';
import 'package:lapaz/data/model/admin/kind_noti.enum.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';

part 'users_firebase.g.dart';

@JsonSerializable()
class UserFirebase {
  UserFirebase({
    this.id,
    this.status,
    this.store,
    this.userType,
    this.zone,
    this.lastNotificationKind,
    this.waitPayment,
  });

  factory UserFirebase.fromJson(Map<String, dynamic> json) =>
      _$UserFirebaseFromJson(json);

  final int? id;
  final StatusUserFirebase? status;
  final String? store;
  @JsonKey(name: 'user_type')
  final String? userType;
  final String? zone;

  @JsonKey(name: "last_notification_kind")
  final NotificationKind? lastNotificationKind;
  @JsonKey(name: "wait_payment")
  final bool? waitPayment;


  Map<String, dynamic> toJson() => _$UserFirebaseToJson(this);
}
