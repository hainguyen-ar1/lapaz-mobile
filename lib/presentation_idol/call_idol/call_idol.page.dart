import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/model/extra_route/idol_call_extra.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_order_cubit/conversation_order_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_order.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol_cubit/call_idol_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/idol_call_view.dart';
import 'package:lapaz/presentation_idol/call_idol/manager_idol_cubit/manager_idol_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/bottom_call_page_idol.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/header_idol_call.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/left_menu_idol_call.dart';
import 'package:lapaz/presentation_idol/chat_manager_operation/chat_manager_operation.dart';

class IdolCallPage extends StatelessWidget {
  final bool inCalling = true;
  final IdolCallExtra extra;
  final String zoneId;
  const IdolCallPage({super.key, required this.extra, required this.zoneId});

  @override
  Widget build(BuildContext context) {
    print('---agoraToken: ${extra.agoraToken}');
    print('---extra call idol : ${extra.toString()}');
    setTitleWeb(title: 'V-CAST|予約詳細');
    return Scaffold(
      body: BlocBuilder<ManagerIdolCubit, ManagerIdolState>(
        buildWhen: (previous, current) =>
            previous.isShowChat != current.isShowChat ||
            previous.isShowOrder != current.isShowOrder,
        builder: (showContext, showState) {
          return PopScope(
            canPop: true,
            onPopInvoked: (didPop) {
              // print('---didpop: $didPop');
              context.read<CallIdolCubit>().close();
            },
            child: BlocBuilder<CallIdolCubit, CallIdolState>(
              buildWhen: (previous, current) =>
                  previous != current &&
                  previous.callStatus != current.callStatus,
              builder: (context, state) {
                return Row(
                  children: [
                    const LeftMenuIdolCall(),
                    Expanded(
                      child: Stack(
                        children: [
                          SizedBox(
                            width: 1844.width,
                            height: double.infinity,
                            child: Column(
                              children: [
                                HeaderIdolCall(extra: extra),
                                Expanded(
                                    child: Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 24.width,
                                            vertical: 24.height),
                                        child: Column(
                                          children: [
                                            SizedBox(
                                              height: 40.height,
                                              child: Row(
                                                children: [
                                                  Text(
                                                    extra.tabletName,
                                                    style: MyTextStyle
                                                            .weight500With(
                                                                size: 24.height,
                                                                lineHeight:
                                                                    29.height)
                                                        .copyWith(
                                                            color:
                                                                Colors.black),
                                                  ),
                                                  SizedBox(
                                                    width: 24.width,
                                                  ),
                                                  WrapDisableMultiClick(
                                                    onTap: () {
                                                      context.showLoadingDialog(
                                                          callback: (loading) {
                                                        context
                                                            .read<
                                                                CallIdolCubit>()
                                                            .endCall(
                                                                onError: (err) {
                                                          loading.pop();
                                                          context
                                                              .read<
                                                                  ErrorCubit>()
                                                              .showDialog(
                                                                  messageErr:
                                                                      err);
                                                        }, onSuccess: () {
                                                          loading.pop();
                                                          print(
                                                              '---encall from idol success');
                                                          GoRouter.of(context)
                                                              .pop();
                                                        });
                                                      });
                                                    },
                                                    child: Container(
                                                      height: 40.height,
                                                      width: 88.width,
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                        border: Border.all(
                                                          color: MyColor
                                                              .primary500,
                                                          width: 2,
                                                        ),
                                                      ),
                                                      child: Text(
                                                        StringContent
                                                            .switchTable.text,
                                                        style: MyTextStyle
                                                                .weight700With(
                                                                    size: 14
                                                                        .height,
                                                                    lineHeight: 20
                                                                        .height)
                                                            .copyWith(
                                                                color: MyColor
                                                                    .primary500),
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              height: 24.height,
                                            ),
                                            SizedBox(
                                              height: 808.height,
                                              width: 1368.width,
                                              child: IdolCallView(
                                                  inCalling: inCalling),
                                            ),
                                            SizedBox(
                                              height: 24.height,
                                            ),
                                            BottomCallPageIdol(
                                              tabletId: '${extra.tabletId}',
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: 428.width,
                                      height: double.infinity,
                                      decoration: const BoxDecoration(
                                          border: Border(
                                              left: BorderSide(
                                                  color: MyColor.neutral100,
                                                  width: 1))),
                                      child: RepositoryProvider(
                                        create: (context) =>
                                            ConversationGlobalRepository(),
                                        child: MultiBlocProvider(
                                          providers: [
                                            BlocProvider(
                                              lazy: false,
                                              create: (context) =>
                                                  ConversationOrderCubit(
                                                tabletId: context
                                                    .read<ManagerIdolCubit>()
                                                    .tabletId,
                                                currentUserId: context
                                                        .read<UserRepository>()
                                                        .getUser()
                                                        ?.id ??
                                                    0,
                                              ),
                                            ),
                                            BlocProvider(
                                              lazy: false,
                                              create: (context) =>
                                                  RecordInputGlobalCubit(
                                                      type: ConversationType
                                                          .adminOrder),
                                            ),
                                          ],
                                          child: BlocBuilder<ManagerIdolCubit,
                                              ManagerIdolState>(
                                            buildWhen: (previous, current) =>
                                                previous.roomOrder !=
                                                current.roomOrder,
                                            builder: (context, state) {
                                              return (state.roomOrder != 0)
                                                  ? ConversationOrderPage(
                                                      roomOrder:
                                                          state.roomOrder,
                                                      maxWidth: 234.width,
                                                      heightOutsideConversation:
                                                          1080.height,
                                                      heightListMess:
                                                          904.height,
                                                      widthRecordInput:
                                                          200.width,
                                                    )
                                                  : const Center(
                                                      child: SizedBox(
                                                        height: 40,
                                                        width: 40,
                                                        child:
                                                            CircularProgressIndicator(),
                                                      ),
                                                    );
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ))
                              ],
                            ),
                          ),
                          showState.isShowChat
                              ? Container(
                                  height: double.infinity,
                                  width: 1844.width,
                                  color: Colors.white,
                                  child: const ChatManagerOperation())
                              : const SizedBox(),
                          showState.isShowOrder
                              ? Container(
                                  color: Colors.green,
                                  height: double.infinity,
                                  width: 1844.width,
                                  child: const Text('order'))
                              : const SizedBox(),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
