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
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_operation_cubit/conversation_operation_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/conversation.global.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/record_input.global.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';

class ConversationOperationPage extends StatelessWidget {
  final ConversationType conversationType = ConversationType.adminOperation;
  final int roomOperation;
  final double maxWidth;
  const ConversationOperationPage(
      {super.key, required this.roomOperation, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    print('---roomOperation: $roomOperation');
    context
        .read<ConversationOperationCubit>()
        .emitRoomOperation(id: roomOperation);
    return Container(
      color: MyColor.bgrOperationChat,
      height: 672.height,
      child:
          BlocBuilder<ConversationOperationCubit, ConversationOperationState>(
        buildWhen: (previous, current) =>
            previous.conversations != current.conversations ||
            previous.sendMess != current.sendMess,
        builder: (context, state) {
          return Column(
            children: [
              state.conversations.isEmpty
                  ? const Expanded(
                      child: Center(
                          child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )),
                    )
                  : Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 24.width, vertical: 24.height),
                        child: ConversationGlobal(
                          listConversation: state.conversations,
                          currentUserId:
                              context.read<UserRepository>().getUser()?.id ?? 0,
                          conversationType: conversationType,
                          maxWidth: maxWidth,
                          roomId: state.roomId,
                        ),
                      ),
                    ),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 24.width, vertical: 24.height),
                child:
                    BlocBuilder<RecordInputGlobalCubit, RecordInputGlobalState>(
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
                              colorBorder: MyColor.secondary300,
                            )
                          : RecordInputGlobal(
                              type: ConversationType.adminOperation,
                              widthRecordInput: 463.width,
                            ),
                    );
                  },
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
