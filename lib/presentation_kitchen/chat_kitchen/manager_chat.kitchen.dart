import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/presentation_kitchen/chat_kitchen/admin_kitchen.leftbar.dart';
import 'package:lapaz/presentation_kitchen/chat_kitchen/operation_kitchen.leftbar.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu_kitchen_cubit/menu_kitchen_cubit.dart';

class ManagerChatKitchen extends StatefulWidget {
  const ManagerChatKitchen({super.key});

  @override
  State<ManagerChatKitchen> createState() => _ManagerChatKitchenState();
}

class _ManagerChatKitchenState extends State<ManagerChatKitchen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      var index = _tabController.index;
      var roomTypeSelect =
          RoomTypeKitchenEnum.values.firstWhere((e) => e.index == index);
      context.read<MenuKitchenCubit>().changePageView(type: roomTypeSelect);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 400.width,
        height: 1080.height,
        child: Padding(
          padding: EdgeInsets.only(
              left: 24.width,
              right: 24.width,
              top: 24.height,
              bottom: 24.height),
          child: Column(
            children: [
              TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: MyColor.primary500,
                labelStyle: MyTextStyle.weight500With(
                    size: 14.height, lineHeight: 18.height),
                unselectedLabelStyle: MyTextStyle.weight500With(
                    size: 14.height, lineHeight: 18.height),
                labelPadding: EdgeInsets.zero,
                indicatorColor: MyColor.primary500,
                indicatorWeight: 2,
                unselectedLabelColor: MyColor.neutral300,
                tabs: [
                  Tab(text: StringContent.operation.text),
                  Tab(text: StringContent.manager.text),
                ],
                controller: _tabController,
                onTap: (index) {},
              ),
              SizedBox(height: 16.height),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    OperationKitchenLeftBar(),
                    AdminKitchenLeftbar()
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
