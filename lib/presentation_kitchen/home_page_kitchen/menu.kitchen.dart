import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/presentation_kitchen/chat_kitchen/chat_kitchen.page.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/get_user_web_cubit/get_user_web_cubit.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/icon_menu.kitchen.dart';
import 'package:lapaz/presentation_kitchen/order_kitchen/order_kitchen.page.dart';

class MenuKitchen extends StatelessWidget {
  final IconLeftMenuKitchenType type;
  const MenuKitchen({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    var mHeight = MediaQuery.of(context).size.height;
    print('---$mHeight ${1080.height}');
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      width: 1844.width,
      child: buildMenuKitchen(type),
    );
  }
}

Widget buildMenuKitchen(IconLeftMenuKitchenType type) {
  switch (type) {
    case IconLeftMenuKitchenType.order:
      return const OrderKitchenPage();
    case IconLeftMenuKitchenType.chat:
      return BlocBuilder<GetUserWebCubit, GetUserWebState>(
        buildWhen: (previous, current) => previous.userId != current.userId,
        builder: (context, state) {
          return ChatKitchenPage(
            currentUserId: state.userId,
          );
        },
      );
  }
}
