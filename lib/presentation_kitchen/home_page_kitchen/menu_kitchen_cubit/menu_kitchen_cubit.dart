import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/icon_menu.kitchen.dart';

part 'menu_kitchen_state.dart';

class MenuKitchenCubit extends Cubit<MenuKitchenState> {
  AdminRepo adminRepo = AdminRepo();
  final PageController pageController = PageController();
  MenuKitchenCubit()
      : super(MenuKitchenState(
            typeSelected: IconLeftMenuKitchenType.chat,
            currentPageview: RoomTypeKitchenEnum.chatOperation.index,
            tableSelected: 0,
            tableSelectedKitchen: 0,
            listTableOperation: const [],
            tableMapRoom: const {},
            listTableKitchen: const [],
            tableMapRoomKitchen: const {},
            listOperationChange: 0,
            listKitchenChange: 0)) {
    getListTableOperation();
    getListTableKitchen();
  }

  changeSelected(IconLeftMenuKitchenType type) {
    emit(state.copyWith(typeSelected: type));
  }

  changePageView({required RoomTypeKitchenEnum type}) {
    var index = type.index;
    if ((index - state.currentPageview).abs() == 1) {
      pageController.animateToPage(index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOutExpo);
    } else {
      pageController.jumpToPage(index);
    }
    emit(state.copyWith(currentPageview: index));
  }

  changeTableSelected(int table) async {
    await Future.delayed(const Duration(milliseconds: 2000));
    emit(state.copyWith(tableSelected: table));
  }

  changeTableSelectedKitchen(int table) {
    emit(state.copyWith(tableSelectedKitchen: table));
  }

  getListTableOperation() async {
    var res = await adminRepo.getListTabletAdmin();
    res.when(
      success: (success) {
        print('---getListTableOperation');
        emit(state.copyWith(
            listTableOperation: success.data ?? [],
            listOperationChange: state.listOperationChange + 1));
      },
      error: (error) {
        print('---error MenuKitchenCubit: $error');
      },
    );
    var listTablet = state.listTableOperation;
    if (listTablet.isNotEmpty) {
      for (var element in listTablet) {
        if (element.id != null) {
          var res = await adminRepo.getAllChatRoomAdmin(
              roomType: RoomTypeEnum.chatOperation);
          res.when(
            success: (success) {
              if (success.data != null && success.data!.isNotEmpty) {
                for (int i = 0; i < success.data!.length; i++) {
                  var table = success.data![i].tableId ?? 0;
                  var room = success.data![i].id;
                  if (room != null) {
                    emit(state.copyWith(
                        tableMapRoom: {...state.tableMapRoom, table: room}));
                  }
                }
              }
              print('---map operation: ${state.tableMapRoom}');
            },
            error: (error) {},
          );
        }
      }
    }
  }

  getListTableKitchen() async {
    var res = await adminRepo.getListTabletAdmin();
    res.when(
      success: (success) {
        emit(state.copyWith(
            listTableKitchen: success.data ?? [],
            listKitchenChange: state.listKitchenChange + 1));
      },
      error: (error) {
        print('---error MenuKitchenCubit: $error');
      },
    );
    // var listTablet = state.listTableKitchen;
    // if (listTablet.isNotEmpty) {
    //   for (var element in listTablet) {
    //     if (element.id != null) {

    //     }
    //   }
    // }
    var res123 =
        await adminRepo.getAllChatRoomAdmin(roomType: RoomTypeEnum.chatKitchen);
    res123.when(
      success: (success) {
        if (success.data != null && success.data!.isNotEmpty) {
          for (int i = 0; i < success.data!.length; i++) {
            var table = success.data![i].tableId ?? 0;
            var room = success.data![i].id;
            if (room != null) {
              emit(state.copyWith(tableMapRoomKitchen: {
                ...state.tableMapRoomKitchen,
                table: room
              }));
            }
          }
        }
        print('---map kitchenm : ${state.tableMapRoomKitchen}');
      },
      error: (error) {
        print('--err getListTableKitchen : ${error.content}');
      },
    );
  }
}
