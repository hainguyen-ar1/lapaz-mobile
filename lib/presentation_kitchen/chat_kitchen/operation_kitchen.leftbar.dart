import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation_kitchen/chat_kitchen/item_chat.kitchen.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu_kitchen_cubit/menu_kitchen_cubit.dart';
import 'item_leftbar_cubit/item.leftbar.cubit.dart';

class OperationKitchenLeftBar extends StatelessWidget {
  const OperationKitchenLeftBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuKitchenCubit, MenuKitchenState>(
      buildWhen: (previous, current) =>
          previous.listTableOperation != current.listTableOperation ||
          previous.listOperationChange != current.listOperationChange,
      builder: (context, state) {
        var listData = state.listTableOperation;
        if (listData.isNotEmpty) {
          var tableFirst = listData[0].id ?? 0;
          context.read<MenuKitchenCubit>().changeTableSelected(tableFirst);
          print('---@changeTabelSelected: $tableFirst');
        }
        return ListView.builder(
          itemCount: listData.length,
          itemBuilder: (context, index) {
            var table = listData[index].id ?? 0;
            var roomId = state.tableMapRoom[table];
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
                    previous.tableSelected != current.tableSelected,
                builder: (context, stateTableSelected) {
                  return WrapDisableMultiClick(
                    onTap: () {
                      context
                          .read<MenuKitchenCubit>()
                          .changeTableSelected(table);
                    },
                    child: ItemChatKitchen(
                      isSelected: stateTableSelected.tableSelected == table,
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
