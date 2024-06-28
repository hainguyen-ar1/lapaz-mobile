import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/icon_left_menu.dart';

part 'manager_idol_state.dart';

class ManagerIdolCubit extends Cubit<ManagerIdolState> {
  final int tabletId;
  final IdolRepo idolRepo;
  final PageController pageController = PageController();
  ManagerIdolCubit({required this.tabletId, required this.idolRepo})
      : super(const ManagerIdolState(
            menuSelected: IconLeftMenuIdolType.chat,
            isShowOrder: false,
            isShowChat: false,
            currentPageView: 0,
            roomVtuber: 0,
            roomOperation: 0)) {
    getRoomVtuber();
    getRoomOperation();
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
}
