import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';

import 'tablet.item.admin.cubit.state.dart';

class TabletItemAdminCubit extends Cubit<TabletItemAdminCubitState> {
  final TabletItemAdmin tabletItemAdmin;
  final AdminRepo adminRepo;
  late StreamSubscription<UserFirebase> _listenUserFirebase;
  final Function callBack;

  TabletItemAdminCubit({
    required this.tabletItemAdmin,
    required this.adminRepo,
    required this.callBack,
  }) : super(TabletItemAdminCubitState(
          status: TabletItemStatus.initial,
          tabletItemAdmin: tabletItemAdmin,
          notifications: tabletItemAdmin.notifications ?? [],
        )) {
    _listenUserFirebase = adminRepo
        .listenUserFirebase(userId: tabletItemAdmin.id.toString())
        .listen((event) {
      emit(state.copyWith(status: TabletItemStatus.loading));
      emit(state.copyWith(
          status: TabletItemStatus.success,
          tabletItemAdmin: tabletItemAdmin.copyWith(
            lastNotificationKind: event.lastNotificationKind,
            waitPayment: event.waitPayment,
            status: event.status,
          )));
      getListNotification();
      callBack();
    });
  }

  getListNotification() async {
    var responseGet =
        await adminRepo.getTabletItemAdmin(tabletId: tabletItemAdmin.id ?? -1);
    if (responseGet?.notifications != null) {
      emit(state.copyWith(
          status: TabletItemStatus.success,
          notifications: responseGet?.notifications ?? []));
    }
  }

  acceptNotification() async {
    await adminRepo.acceptNotification(tabletId: tabletItemAdmin.id ?? -1);
  }

  @override
  Future<void> close() {
    _listenUserFirebase.cancel();
    return super.close();
  }
}
