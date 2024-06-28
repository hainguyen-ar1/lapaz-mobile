import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/enum/type_button_chat.manager.dart';
import 'package:lapaz/presentation/share_widget/simple_button.admin.dart';
import 'package:lapaz/presentation_idol/call_idol/manager_idol_cubit/manager_idol_cubit.dart';

class ManagerChatIdol extends StatefulWidget {
  const ManagerChatIdol({super.key});

  @override
  State<ManagerChatIdol> createState() => _ManagerChatIdolState();
}

class _ManagerChatIdolState extends State<ManagerChatIdol>
    with TickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      var index = _tabController.index;
      var roomTypeSelect =
          RoomTypeIdolEnum.values.firstWhere((e) => e.index == index);
      context.read<ManagerIdolCubit>().changePageView(type: roomTypeSelect);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400.width,
      height: MediaQuery.of(context).size.height - 72.height,
      child: Padding(
        padding:
            EdgeInsets.symmetric(horizontal: 24.width, vertical: 24.height),
        child: Column(
          children: [
            Container(
              height: 42.height,
              child: TabBar(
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
                  Tab(text: StringContent.manager.us ?? ''),
                  Tab(text: StringContent.operation.us ?? ''),
                ],
                controller: _tabController,
                onTap: (index) {},
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) => Text('Manager $index'),
                      itemCount: 20,
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) => Text('Operation $index'),
                      itemCount: 20,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                // const Spacer(),
                SimpleButtonAdmin(
                    type: TypeButtonManagerChat.report,
                    content: StringContent.report.text,
                    width: 168.width,
                    icon: SvgPicture.asset(AssetPath().icToken),
                    paddingIconText: 8.height,
                    enable: true,
                    height: 76.height,
                    onTap: () {
                      print('---report');
                    }),
                const Spacer(),
                SimpleButtonAdmin(
                    type: TypeButtonManagerChat.ringKitchen,
                    content: StringContent.ringKitchen.text,
                    width: 168.width,
                    icon: SvgPicture.asset(AssetPath().icCheff),
                    paddingIconText: 8.height,
                    enable: true,
                    height: 76.height,
                    onTap: () {
                      print('---report');
                    }),
                // const Spacer(),
              ],
            )
          ],
        ),
      ),
    );
  }
}
