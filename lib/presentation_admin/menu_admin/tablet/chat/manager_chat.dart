// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/component/loading/loading.cubit.dart';
import 'package:lapaz/const/component/toast/toast.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/enum/type_button_chat.manager.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation/share_widget/simple_button.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/call_admin_cubit/call_admin_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat_page/manager_operation_page/manager.operation.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat_page/manager_vtuber_page/manager.vtuber.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

import 'manager_chat_page/manager_kitchen_page/manager.kitchen.cubit.dart';
import 'manager_chat_page/manager_kitchen_page/manager.kitchen.page.dart';
import 'manager_chat_page/manager_operation_page/manager.operation.cubit.dart';
import 'manager_chat_page/manager_order_page/manager.order.cubit.dart';
import 'manager_chat_page/manager_order_page/manager.order.page.dart';
import 'manager_chat_page/manager_vtuber_page/manager.vtuber.cubit.dart';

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
    var tabletId = context.read<TabletAdminCubit>().state.tabletSelectedId;
    return SizedBox(
        width: 346.width,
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
                  Tab(text: StringContent.orders.text),
                  Tab(text: StringContent.vtuber.text),
                  Tab(text: StringContent.operation.text),
                  Tab(text: StringContent.kitchen.text),
                ],
                controller: _tabController,
                onTap: (index) {},
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    BlocProvider(
                      lazy: false,
                      create: (context) => ManagerOrderCubit(
                        roomId:
                            context.read<TabletAdminCubit>().state.roomOrder,
                        adminRepo: context.read<AdminRepo>(),
                      ),
                      child: const ManagerOrderPage(),
                    ),
                    BlocProvider(
                      lazy: false,
                      create: (context) => ManagerVtuberCubit(
                        roomId:
                            context.read<TabletAdminCubit>().state.roomVtuber,
                        adminRepo: context.read<AdminRepo>(),
                      ),
                      child: const ManagerVtuberPage(),
                    ),
                    BlocProvider(
                      lazy: false,
                      create: (context) => ManagerOperationCubit(
                          roomId: context
                              .read<TabletAdminCubit>()
                              .state
                              .roomOperation,
                          authenticationRepository:
                              context.read<AuthenticationRepository>()),
                      child: const ManagerOperationPage(),
                    ),
                    BlocProvider(
                      lazy: false,
                      create: (context) => ManagerKitchenCubit(
                          roomId: context
                              .read<TabletAdminCubit>()
                              .state
                              .roomKitchen,
                          authenticationRepository:
                              context.read<AuthenticationRepository>()),
                      child: const ManagerKitchenPage(),
                    )
                  ],
                ),
              ),
              Row(
                children: [
                  StreamBuilder<UserFirebase>(
                      stream: context
                          .read<AdminRepo>()
                          .listenUserFirebase(userId: '$tabletId'),
                      builder: (context, snapshot) {
                        print('----stream builder> ${snapshot.data?.status}');
                        return SimpleButtonAdmin(
                          type: TypeButtonManagerChat.interrupt,
                          content: StringContent.interrupt.text,
                          width: 141.width,
                          icon: SvgPicture.asset(AssetPath().icInterrupt),
                          paddingIconText: 8.height,
                          height: 76.height,
                          onTap: () {
                            // var mic =
                            //     context.read<CallAdminCubit>().state.micOn;
                            // print('---micon $mic');
                            checkMicrophonePermissionAndCallFunction(
                                hasPermission: () {
                              context.showLoadingDialog(callback: (loading) {
                                context.read<CallAdminCubit>().checkJoinCall(
                                    onSuccess: (channel, agoraToken) {
                                      loading.pop();
                                      context.read<CallAdminCubit>().callAgora(
                                          channelName: channel,
                                          agoraToken: agoraToken);
                                      context
                                          .read<TabletAdminCubit>()
                                          .showCall();
                                    },
                                    onErr: (errMessage) {
                                      loading.pop();
                                      context
                                          .read<ErrorCubit>()
                                          .showDialog(messageErr: errMessage);
                                    },
                                    tabletId: '$tabletId');
                              });
                            }, noPermission: (noPermission) {
                              context.showErrorDialog(
                                  title: StringContent.errPermission.text,
                                  content: noPermission);
                            });
                          },
                          enable: (snapshot.data?.status ==
                                  StatusUserFirebase.waiting ||
                              snapshot.data?.status ==
                                  StatusUserFirebase.surving),
                        );
                      }),
                  const Spacer(),
                  SimpleButtonAdmin(
                    type: TypeButtonManagerChat.ringKitchen,
                    content: StringContent.ringKitchen.text,
                    width: 141.width,
                    icon: SvgPicture.asset(AssetPath().icCheff),
                    paddingIconText: 8.height,
                    height: 76.height,
                    onTap: () async {
                      context.read<LoadingCubit>().makeLoading(seconds: 10);
                      await context
                          .read<CallAdminCubit>()
                          .callKitchen(tabletId: tabletId);
                      showToast(
                          context: context,
                          color: const Color(0xFFCEF6CA),
                          timeHint: 5,
                          msg: StringContent.notifyCallKitchenSuccess.text);
                      context.read<LoadingCubit>().makeNoneLoading();
                    },
                    enable: true,
                  ),
                ],
              )
            ],
          ),
        ));
  }
}
