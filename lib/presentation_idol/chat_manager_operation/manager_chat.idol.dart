import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/component/loading/loading.cubit.dart';
import 'package:lapaz/const/component/toast/toast.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/enum/type_button_chat.manager.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation/share_widget/simple_button.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat_page/manager_operation_page/manager.operation.cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat_page/manager_operation_page/manager.operation.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat_page/manager_vtuber_page/manager.vtuber.cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat_page/manager_vtuber_page/manager.vtuber.page.dart';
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
    return BlocBuilder<ManagerIdolCubit, ManagerIdolState>(
      builder: (context, state) {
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
                      BlocProvider(
                        create: (context) => ManagerVtuberCubit(
                          roomId: state.roomVtuber,
                          adminRepo: AdminRepo(),
                        ),
                        child: const ManagerVtuberPage(),
                      ),
                      BlocProvider(
                        create: (context) => ManagerOperationCubit(
                            authenticationRepository:
                                context.read<AuthenticationRepository>(),
                            roomId: state.roomOperation),
                        child: const ManagerOperationPage(),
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
                        onTap: () async{
                          context.read<LoadingCubit>().makeLoading(seconds: 10);
                          await context.read<ManagerIdolCubit>().report();
                          showToast(context: context, color: const Color(0xFFCEF6CA), timeHint: 5, msg: StringContent.notifyReportSuccess.text);
                          context.read<LoadingCubit>().makeNoneLoading();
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
                        onTap: () async {
                          context.read<LoadingCubit>().makeLoading(seconds: 10);
                          await context.read<ManagerIdolCubit>().callKitchen();
                          showToast(context: context, color: const Color(0xFFCEF6CA), timeHint: 5, msg: StringContent.notifyCallKitchenSuccess.text);
                          context.read<LoadingCubit>().makeNoneLoading();
                        }),
                    // const Spacer(),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
