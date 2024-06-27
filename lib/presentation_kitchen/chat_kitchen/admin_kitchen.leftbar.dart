import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/presentation_kitchen/chat_kitchen/item_chat.kitchen.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu_kitchen_cubit/menu_kitchen_cubit.dart';

class AdminKitchenLeftbar extends StatelessWidget {
  const AdminKitchenLeftbar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuKitchenCubit, MenuKitchenState>(
      buildWhen: (previous, current) =>
          previous.listTableKitchen != current.listTableKitchen,
      builder: (context, state) {
        var listData = state.listTableKitchen;
        var tableFirst = listData[0].id ?? 0;
        context.read<MenuKitchenCubit>().changeTableSelectedKitchen(tableFirst);
        return ListView.builder(
          itemCount: listData.length,
          itemBuilder: (context, index) {
            var table = listData[index].id ?? 0;
            return WrapDisableMultiClick(
                onTap: () {
                  context
                      .read<MenuKitchenCubit>()
                      .changeTableSelectedKitchen(table);
                },
                child: ItemChatKitchen(
                  item: listData[index],
                ));
          },
        );
      },
    );
  }
}
