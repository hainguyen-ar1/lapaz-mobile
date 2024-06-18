import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/enum/type_button.admin.dart';
import 'package:lapaz/presentation/share_widget/simple_button.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat_page/manager_kitchen.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat_page/manager_operation.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat_page/manager_order.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat_page/manager_vtuber.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

class ManagerChat extends StatefulWidget {
  const ManagerChat({super.key});

  @override
  State<ManagerChat> createState() => _ManagerChatState();
}

class _ManagerChatState extends State<ManagerChat>
    with TickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      var index = _tabController.index;
      var roomTypeSelect =
          RoomTypeEnum.values.firstWhere((e) => e.index == index);
      context.read<TabletAdminCubit>().changePageView(type: roomTypeSelect);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 346.width,
        height: 672.height,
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
                  Tab(text: StringContent.vtuber.us),
                  Tab(text: StringContent.order.us),
                  Tab(text: StringContent.operation.us),
                  Tab(text: StringContent.kitchen.us),
                ],
                controller: _tabController,
                onTap: (index) {},
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    ManagerVtuberPage(),
                    ManagerOrderPage(),
                    ManagerOperationPage(),
                    ManagerKitchenPage()
                  ],
                ),
              ),
              Row(
                children: [
                  SimpleButtonAdmin(
                      type: TypeButtonAdmin.interrupt,
                      content: StringContent.interrupt.text,
                      width: 141.width,
                      icon: SvgPicture.asset(AssetPath().icInterrupt),
                      paddingIconText: 8.height,
                      height: 76.height,
                      onTap: () {
                        context.read<TabletAdminCubit>().showCall();
                      }),
                  const Spacer(),
                  SimpleButtonAdmin(
                      type: TypeButtonAdmin.ringKitchen,
                      content: StringContent.ringKitchen.text,
                      width: 141.width,
                      icon: SvgPicture.asset(AssetPath().icCheff),
                      paddingIconText: 8.height,
                      height: 76.height,
                      onTap: () {}),
                ],
              )
            ],
          ),
        ));
  }
}
