import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/base/status_response.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';

part 'tablet_admin_state.dart';

class TabletAdminCubit extends Cubit<TabletAdminState> {
  final AdminRepo _adminRepo = AdminRepo();
  final PageController pageController = PageController();
  TabletAdminCubit()
      : super(TabletAdminState(
            screenShow: TabletAdminScreenShow.listTablet,
            roomVtuber: 0,
            roomOrder: 0,
            roomOperation: 0,
            roomKitchen: 0,
            tabletSelectedId: 0,
            currentPageView: RoomTypeEnum.chatCustomer.index,
            loadListTabletDone: false,
            listTabletChange: 0,
            roomNameCustomer: '',
            roomType: RoomTypeEnum.chatCustomer,
            listTablet: const [])) {
    getListTabletAdmin();
  }
  changeTablet({required String roomNameCustomer}) {
    emit(state.copyWith(roomNameCustomer: roomNameCustomer));
  }

  String get nameTablet {
    var currentTablet = state.listTablet.firstWhere(
        (element) => element.id == state.tabletSelectedId,
        orElse: () => TabletItemAdmin());
    var nameTablet =
        '${StringContent.numTable.text}${currentTablet.id}-${currentTablet.zone?.name ?? ''}';
    return nameTablet;
  }

  getListTabletAdmin() async {
    var res = await _adminRepo.getListTabletAdmin();
    res.when(success: (success) {
      emit(state.copyWith(
        listTablet: success.data ?? [],
        listTabletChange: state.listTabletChange + 1,
        loadListTabletDone: true,
      ));
    }, error: (error) {
      emit(state.copyWith(
        loadListTabletDone: true,
      ));
      print('---err getListTabletAdmin ${error.content}');
    });
  }

  changePageView({required RoomTypeEnum type}) {
    var index = type.index;
    if ((index - state.currentPageView).abs() == 1) {
      pageController.animateToPage(index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOutExpo);
    } else {
      pageController.jumpToPage(index);
    }
    emit(state.copyWith(currentPageView: index, roomType: type));
  }

  getRoomVtuber(
      {required int tabletId,
      required Function(int) roomVtuber,
      required Function(StatusResponse) err}) async {
    var res = await _adminRepo.getChatRoomAdmin(
        userId: tabletId, roomType: RoomTypeEnum.chatTalent);
    res.when(success: (success) {
      if (success.data == null || success.data!.isEmpty) {
        err(StatusResponse(
            status: StatusRes.error.text, content: MyError.nullData));
        return;
      } else {
        var roomId = success.data?[0].id ?? 0;
        emit(state.copyWith(roomVtuber: roomId));
        roomVtuber(roomId);
      }
    }, error: (error) {
      err(error);
    });
  }

  getRoomOrder({required int tabletId}) async {
    // await Future.delayed(const Duration(milliseconds: 4000));
    var res = await _adminRepo.getChatRoomAdmin(
        userId: tabletId, roomType: RoomTypeEnum.chatCustomer);
    res.when(
        success: (success) {
          if (success.data != null && success.data!.isNotEmpty) {
            emit(state.copyWith(roomOrder: success.data![0].id ?? 0));
          }
        },
        error: (error) {});
  }

  getRoomOperation({required int tabletId}) async {
    // await Future.delayed(const Duration(milliseconds: 4000));
    var res = await _adminRepo.getChatRoomAdmin(
        userId: tabletId, roomType: RoomTypeEnum.chatOperation);
    res.when(
        success: (success) {
          if (success.data != null && success.data!.isNotEmpty) {
            emit(state.copyWith(roomOperation: success.data![0].id ?? 0));
          }
        },
        error: (error) {});
  }

  getRoomKitchen({required int tabletId}) async {
    // await Future.delayed(const Duration(milliseconds: 4000));
    var res = await _adminRepo.getChatRoomAdmin(
        userId: tabletId, roomType: RoomTypeEnum.chatKitchen);
    res.when(
        success: (success) {
          if (success.data != null && success.data!.isNotEmpty) {
            emit(state.copyWith(roomKitchen: success.data![0].id ?? 0));
          }
        },
        error: (error) {});
  }

  showListTablet() {
    emit(state.copyWith(screenShow: TabletAdminScreenShow.listTablet));
  }

  showChat({required int roomVtuberId, required int roomSelectedId}) {
    emit(state.copyWith(
        screenShow: TabletAdminScreenShow.chat, roomVtuber: roomVtuberId));
    getRoomOrder(tabletId: roomSelectedId);
    getRoomOperation(tabletId: roomSelectedId);
    getRoomKitchen(tabletId: roomSelectedId);
  }

  showCall() {
    emit(state.copyWith(screenShow: TabletAdminScreenShow.call));
  }

  selectTablet({required int id}) {
    emit(state.copyWith(tabletSelectedId: id));
  }
}
