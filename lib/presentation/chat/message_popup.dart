import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation/chat/record_tablet_cubit/record_tablet_cubit.dart';
import 'package:lapaz/presentation/chat/voice/record_input.dart';
import 'package:lapaz/presentation/chat/widget_conversation/bottom_input.dart';
import 'package:lapaz/presentation/chat/view_conversation_tablet.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/bottom_input.global.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/record_input.global.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/focus_node_cubit/focus_node_cubit.dart';

import 'tablet_conversation_cubit/tablet_conversation_cubit.dart';

class MessagePopup extends StatelessWidget {
  const MessagePopup({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TabletConversationCubit, TabletConversationState>(
      builder: (context, tabletConversationState) {
        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
            ConversationGlobalRepository()
                .readMessage(roomId: tabletConversationState.roomId);
          },
          child: Column(
            children: [
              Container(
                width: 444.width,
                height: 40.height,
                decoration: const BoxDecoration(
                    color: MyColor.primary500,
                    borderRadius: BorderRadiusDirectional.only(
                        topStart: Radius.circular(16),
                        topEnd: Radius.circular(16))),
                child: Row(
                  children: [
                    SizedBox(
                      width: 24.width,
                    ),
                    SvgPicture.asset(
                      AssetPath().icMess,
                      height: 24.height,
                      width: 24.height,
                    ),
                    SizedBox(
                      width: 8.width,
                    ),
                    Text(
                      StringContent.chat.text,
                      style: MyTextStyle.weight500With(
                              size: 20.height, lineHeight: 24.height)
                          .copyWith(color: Colors.white),
                    ),
                    const Spacer(),
                    GestureDetector(
                        onTap: () => context.read<NavbarCubit>().closeMessage(),
                        child: Icon(Icons.close,
                            color: Colors.white, size: 24.height)),
                    SizedBox(
                      width: 24.width,
                    )
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  // height: SizeConst.sizeHeight(context: context) - 205,
                  width: 444.width,
                  decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.35),
                      borderRadius: const BorderRadiusDirectional.only(
                          bottomStart: Radius.circular(16),
                          bottomEnd: Radius.circular(16))),
                  child: Column(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 24.width,
                            right: 24.width,
                            top: 4.height,
                          ),
                          child: ConversationTablet(
                            currentUserId:
                                context.read<UserRepository>().getUser()?.id ??
                                    0,
                          ),
                        ),
                      ),
                      isWeb
                          ? Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 24.width, vertical: 24.height),
                              child: BlocBuilder<RecordInputGlobalCubit,
                                  RecordInputGlobalState>(
                                buildWhen: (previous, current) =>
                                    previous.recordStatus !=
                                    current.recordStatus,
                                builder: (context, state) {
                                  return AnimatedSwitcher(
                                    duration:
                                        const Duration(milliseconds: 1000),
                                    child: state.recordStatus ==
                                            RecordStatus.sended
                                        ? BlocProvider(
                                            lazy: false,
                                            create: (context) =>
                                                FocusNodeCubit(),
                                            child: BottomInputGlobal(
                                              isCustomer: true,
                                              callbackSendText: (p0) {
                                                print('---send $p0');
                                                context
                                                    .read<
                                                        TabletConversationCubit>()
                                                    .sendMessage();
                                              },
                                              conversationType:
                                                  ConversationType.customer,
                                            ),
                                          )
                                        : RecordInputGlobal(
                                            type: ConversationType.customer,
                                            widthRecordInput: 463.width,
                                          ),
                                  );
                                },
                              ),
                            )
                          : Padding(
                              padding: EdgeInsets.only(
                                  left: 24.width,
                                  right: 24.width,
                                  top: 16.height,
                                  bottom: 24.height),
                              child: BlocBuilder<RecordTabletCubit,
                                  RecordTabletState>(
                                buildWhen: (previous, current) =>
                                    previous != current &&
                                    previous.recordStatus !=
                                        current.recordStatus,
                                builder: (context, state) {
                                  return AnimatedSwitcher(
                                    duration:
                                        const Duration(milliseconds: 1000),
                                    child: state.recordStatus ==
                                            RecordStatus.sended
                                        ? const BottomInputTablet()
                                        : const RecordInput(),
                                  );
                                },
                              ),
                            )
                    ],
                  ),
                ),
              ),

              // const BottomInputTablet()
            ],
          ),
        );
      },
    );
  }
}
