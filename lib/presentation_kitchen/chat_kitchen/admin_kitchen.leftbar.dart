import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation_kitchen/chat_kitchen/item_chat.kitchen.dart';
import 'package:lapaz/presentation_kitchen/chat_kitchen/item_leftbar_cubit/item.leftbar.cubit.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu_kitchen_cubit/menu_kitchen_cubit.dart';

class AdminKitchenLeftbar extends StatelessWidget {
  const AdminKitchenLeftbar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuKitchenCubit, MenuKitchenState>(
      buildWhen: (previous, current) =>
          previous.listTableKitchen != current.listTableKitchen ||
          previous.listKitchenChange != current.listKitchenChange,
      builder: (context, state) {
        var listData = state.tableMapRoomKitchen.keys.toList();
        if (listData.isNotEmpty) {
          var tableFirst = listData.first;
          context
              .read<MenuKitchenCubit>()
              .changeTableSelectedKitchen(tableFirst);
        }
        return listData.isEmpty
            ? const SizedBox()
            : ListView.builder(
                itemCount: listData.length,
                itemBuilder: (context, index) {
                  var table = listData[index];
                  var roomId = state.tableMapRoomKitchen[table];
                  print("tabletable: ${table}");
                  print("tabletableroomId: ${roomId}");
                  return BlocProvider(
                      create: (context) => ItemLeftBarCubit(
                          roomId: roomId.toString(),
                          userId: context
                                  .read<AuthenticationRepository>()
                                  .currentUser
                                  ?.id ??
                              -1),
                      child: BlocBuilder<MenuKitchenCubit, MenuKitchenState>(
                        buildWhen: (previous, current) =>
                            previous.tableSelectedKitchen !=
                            current.tableSelectedKitchen,
                        builder: (context, stateTableSelected) {
                          return WrapDisableMultiClick(
                            onTap: () {
                              context
                                  .read<MenuKitchenCubit>()
                                  .changeTableSelectedKitchen(table);
                            },
                            child: ItemChatKitchen(
                              isSelected:
                                  stateTableSelected.tableSelectedKitchen ==
                                      table,
                            ),
                          );
                        },
                      ));
                },
              );
      },
    );
  }
}
