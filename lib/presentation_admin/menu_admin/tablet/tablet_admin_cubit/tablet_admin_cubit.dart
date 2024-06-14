import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/base/status_response.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';

part 'tablet_admin_state.dart';

class TabletAdminCubit extends Cubit<TabletAdminState> {
  final AdminRepo _adminRepo = AdminRepo();
  TabletAdminCubit()
      : super(const TabletAdminState(
            screenShow: TabletAdminScreenShow.listTablet,
            roomVtuber: 0,
            roomOrder: 0,
            roomOperation: 0,
            roomKitchen: 0));

  getRoomVtuber(
      {required int tabletId,
      required Function(int) roomVtuber,
      required Function(StatusResponse) err}) async {
    var res = await _adminRepo.getChatRoomAdmin(
        userId: tabletId, roomType: RoomTypeEnum.chatTalent);
    res.when(success: (success) {
      var roomId = success.data?[0].id ?? 0;
      emit(state.copyWith(roomVtuber: roomId));
      roomVtuber(roomId);
    }, error: (error) {
      err(error);
    });
  }

  getRoomOrder({required int tabletId}) async {
    var res = await _adminRepo.getChatRoomAdmin(
        userId: tabletId, roomType: RoomTypeEnum.chatCustomer);
    res.when(success: (success) {}, error: (error) {});
  }

  getRoomOperation({required int tabletId}) async {
    var res = await _adminRepo.getChatRoomAdmin(
        userId: tabletId, roomType: RoomTypeEnum.chatOperation);
    res.when(success: (success) {}, error: (error) {});
  }

  getRoomKitchen({required int tabletId}) async {
    var res = await _adminRepo.getChatRoomAdmin(
        userId: tabletId, roomType: RoomTypeEnum.chatKitchen);
    res.when(success: (success) {}, error: (error) {});
  }

  showListTablet() {
    emit(state.copyWith(screenShow: TabletAdminScreenShow.listTablet));
  }

  showChat() {
    emit(state.copyWith(screenShow: TabletAdminScreenShow.chat));
  }

  showCall() {
    emit(state.copyWith(screenShow: TabletAdminScreenShow.call));
  }
}
