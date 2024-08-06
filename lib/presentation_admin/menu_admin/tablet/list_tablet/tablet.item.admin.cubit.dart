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

  TabletItemAdminCubit({required this.tabletItemAdmin, required this.adminRepo})
      : super(TabletItemAdminCubitState(
          status: TabletItemStatus.initial,
          tabletItemAdmin: tabletItemAdmin,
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
    });
  }

  @override
  Future<void> close() {
    _listenUserFirebase.cancel();
    return super.close();
  }
}
