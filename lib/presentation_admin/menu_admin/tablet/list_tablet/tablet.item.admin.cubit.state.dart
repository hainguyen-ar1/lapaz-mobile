import 'package:equatable/equatable.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';

enum TabletItemStatus { initial, loading, success, error }

class TabletItemAdminCubitState extends Equatable {
  final TabletItemStatus status;
  final TabletItemAdmin tabletItemAdmin;
  final List<NotificationTablet> notifications;
  const TabletItemAdminCubitState(
      {required this.status, required this.tabletItemAdmin, required this.notifications});

  @override
  List<Object> get props => [status, tabletItemAdmin, notifications, notifications.length];

  TabletItemAdminCubitState copyWith({
    TabletItemStatus? status,
    TabletItemAdmin? tabletItemAdmin,
    List<NotificationTablet>? notifications,
  }) =>
      TabletItemAdminCubitState(
        status: status ?? this.status,
        tabletItemAdmin: tabletItemAdmin ?? this.tabletItemAdmin,
        notifications: notifications ?? this.notifications,
      );
}
