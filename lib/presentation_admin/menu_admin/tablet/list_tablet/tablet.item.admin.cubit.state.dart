import 'package:equatable/equatable.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';

enum TabletItemStatus { initial, loading, success, error }

class TabletItemAdminCubitState extends Equatable {
  final TabletItemStatus status;
  final TabletItemAdmin tabletItemAdmin;
  const TabletItemAdminCubitState(
      {required this.status, required this.tabletItemAdmin});

  @override
  List<Object> get props => [status, tabletItemAdmin];

  TabletItemAdminCubitState copyWith({
    TabletItemStatus? status,
    TabletItemAdmin? tabletItemAdmin,
  }) =>
      TabletItemAdminCubitState(
        status: status ?? this.status,
        tabletItemAdmin: tabletItemAdmin ?? this.tabletItemAdmin,
      );
}
