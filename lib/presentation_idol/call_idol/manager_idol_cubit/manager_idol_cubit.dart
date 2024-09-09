import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/idol/get_tablet.res.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/icon_left_menu.dart';

part 'manager_idol_state.dart';

class ManagerIdolCubit extends Cubit<ManagerIdolState> {
  final int tabletId;
  final IdolRepo idolRepo;
  final UserRepository userRepository;
  final String zoneId;
  final PageController pageController = PageController();
  ManagerIdolCubit(
      {required this.tabletId,
      required this.idolRepo,
      required this.zoneId,
      required this.userRepository})
      : super(ManagerIdolState(
          menuSelected: IconLeftMenuIdolType.chat,
          isShowOrder: false,
          isShowChat: false,
          currentPageView: 0,
          roomVtuber: 0,
          roomOperation: 0,
          roomOrder: 0,
          tablets: GetTabletResponse(),
        )) {
    getTableOfZone(zoneId: int.parse(zoneId));
    getRoomVtuber();
    getRoomOperation();
    getRoomOrder();
  }
  void getTableOfZone({required int zoneId}) async {
    var res = await idolRepo.getTabletAvilableForTalent(
        storeId: '${userRepository.getUser()?.storeId ?? 1}',
        zoneId: '$zoneId');
    print(res.response.data);
    emit(state.copyWith(tablets: res.response));
  }

  getRoomOrder() async {
    var res = await idolRepo.getRoom(
        tabletId: '$tabletId', roomType: RoomTypeEnum.chatCustomer);
    res.when(
      success: (success) async {
        if (success.data != null && success.data!.isNotEmpty) {
          await Future.delayed(const Duration(seconds: 1)); //hard
          emit(state.copyWith(roomOrder: success.data!.first.id ?? 0));
        }
      },
      error: (error) {
        print('---err getRoomOrder: $error');
      },
    );
  }

  getRoomVtuber() async {
    var res = await idolRepo.getRoom(
        tabletId: '$tabletId', roomType: RoomTypeEnum.chatTalent);
    res.when(
      success: (success) {
        if (success.data != null && success.data!.isNotEmpty) {
          emit(state.copyWith(roomVtuber: success.data!.first.id ?? 0));
        }
      },
      error: (error) {
        print('---err getRoomVtuber: $error');
      },
    );
  }

  getRoomOperation() async {
    var res = await idolRepo.getRoom(
        tabletId: '$tabletId', roomType: RoomTypeEnum.chatOperation);
    res.when(
      success: (success) {
        if (success.data != null && success.data!.isNotEmpty) {
          emit(state.copyWith(roomOperation: success.data!.first.id ?? 0));
        }
      },
      error: (error) {
        print('---err getRoomVtuber: $error');
      },
    );
  }

  changePageView({required RoomTypeIdolEnum type}) {
    var index = type.index;
    if ((index - state.currentPageView).abs() == 1) {
      pageController.animateToPage(index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOutExpo);
    } else {
      pageController.jumpToPage(index);
    }
    emit(state.copyWith(currentPageView: index));
  }

  changeSelectedMenu({required IconLeftMenuIdolType type}) {
    emit(state.copyWith(
        menuSelected: type, isShowOrder: type == IconLeftMenuIdolType.order));
  }

  changeShowChat() {
    emit(state.copyWith(
      isShowChat: !state.isShowChat,
    ));
  }

  changeShowOrder() {
    emit(state.copyWith(
      isShowOrder: !state.isShowOrder,
    ));
  }

  callKitchen() async {
    await idolRepo.callKitchen(tabletId: tabletId);
  }

  report() async {
    await idolRepo.report(tabletId: tabletId);
  }
}
