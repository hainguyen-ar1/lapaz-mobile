import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation/chat/record_tablet_cubit/record_tablet_cubit.dart';
import 'package:lapaz/presentation/share_widget/simple_button.voice.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_kitchen_cubit/conversation_kitchen_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/conversation.global.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/record_input.global.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';

class ConversationKitchenPage extends StatelessWidget {
  final ConversationType conversationType = ConversationType.adminKitchen;
  final int roomKitchen;
  final double maxWidth;
  const ConversationKitchenPage(
      {super.key, required this.roomKitchen, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    print('---@ build ConversationKitchenPage');
    context.read<ConversationKitchenCubit>().emitRoomOperation(id: roomKitchen);
    return Container(
      color: MyColor.bgrKitchenChat,
      height: 672.height,
      child: (roomKitchen == 0)
          ? const Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 24.width, vertical: 24.height),
                    child: BlocBuilder<ConversationKitchenCubit,
                        ConversationKitchenState>(
                      buildWhen: (previous, current) =>
                          previous.conversations != current.conversations ||
                          previous.sendMess != current.sendMess,
                      builder: (context, state) {
                        return ConversationGlobal(
                          listConversation: state.conversations,
                          currentUserId:
                              context.read<UserRepository>().getUser()?.id ?? 0,
                          conversationType: conversationType,
                          maxWidth: maxWidth,
                          roomId: state.roomId,
                        );
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 24.width, vertical: 24.height),
                  child: BlocBuilder<RecordInputGlobalCubit,
                      RecordInputGlobalState>(
                    buildWhen: (previous, current) =>
                        previous.recordStatus != current.recordStatus,
                    builder: (context, state) {
                      return AnimatedSwitcher(
                        duration: const Duration(milliseconds: 1000),
                        child: state.recordStatus == RecordStatus.sended
                            ? SimpleButtonVoice(
                                type: conversationType,
                                content: StringContent.record.text,
                                width: 192.width,
                                icon: SvgPicture.asset(
                                  AssetPath().icRecordMic,
                                  width: 24.height,
                                  height: 24.height,
                                ),
                                paddingIconText: 8.width,
                                height: 52.height,
                                onTap: () {
                                  checkMicrophonePermissionAndCallFunction(
                                    hasPermission: () {
                                      context
                                          .read<RecordInputGlobalCubit>()
                                          .start();
                                    },
                                    noPermission: (e) {
                                      context.showErrorDialog(
                                        title: StringContent.errPermission.text,
                                        content: e,
                                      );
                                    },
                                  );
                                },
                                colorBorder: const Color(0xFF6BA2C3),
                              )
                            : RecordInputGlobal(
                                type: ConversationType.adminKitchen,
                                widthRecordInput: 463.width,
                              ),
                      );
                    },
                  ),
                )
              ],
            ),
    );
  }
}
