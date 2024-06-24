import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/presentation/chat/record_tablet_cubit/record_tablet_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_order_cubit/conversation_order_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_vtuber_cubit/conversation_vtuber_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_player_global_cubit/record_player_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/record_player.global.dart';

class RecordInputGlobal extends StatelessWidget {
  final ConversationType type;
  const RecordInputGlobal({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.height,
      // width: 396.width,
      decoration: BoxDecoration(
        color: MyColor.primary500,
        borderRadius: BorderRadius.circular(1000),
        border: Border.all(color: MyColor.neutral400, width: 1),
      ),
      child: Center(
        child: BlocBuilder<RecordInputGlobalCubit, RecordInputGlobalState>(
          buildWhen: (previous, current) =>
              previous.recordStatus != current.recordStatus,
          builder: (context, state) {
            return Row(
              children: [
                Expanded(
                  child: state.recordStatus == RecordStatus.recording
                      ? BlocBuilder<RecordInputGlobalCubit,
                          RecordInputGlobalState>(
                          buildWhen: (previous, current) =>
                              previous.recordDuration !=
                                  current.recordDuration ||
                              previous.amplitude != current.amplitude,
                          builder: (context, state) {
                            return Text(
                                'duration ${state.recordDuration} amli ${state.amplitude.current} amli max ${state.amplitude.max}');
                          },
                        )
                      : state.recordStatus == RecordStatus.complete
                          ? Row(
                              children: [
                                SizedBox(
                                    width: 500,
                                    height: 56,
                                    child: BlocProvider(
                                      lazy: false,
                                      create: (context) =>
                                          RecordPlayerGlobalCubit(
                                              source: context
                                                  .read<
                                                      RecordInputGlobalCubit>()
                                                  .state
                                                  .pathRecord),
                                      // source:
                                      //     'https://lapaz-bucket.s3.us-east-2.amazonaws.com/lapaz_rj4mo_1718880102043.m4a'),
                                      child: RecordPlayerGlobal(
                                        type: type,
                                      ),
                                    )),
                                const Spacer()
                              ],
                            )
                          // ? const Text('player')
                          : const SizedBox(),
                ),
                state.recordStatus == RecordStatus.recording
                    ? WrapDisableMultiClick(
                        onTap: () {
                          context.read<RecordInputGlobalCubit>().stop();
                          // context.read<RecordInputGlobalCubit>().stopRecord();
                        },
                        child: Align(
                          alignment: Alignment.center,
                          child: Icon(Icons.stop,
                              color: Colors.white, size: 50.height),
                        ),
                      )
                    : const SizedBox(),
                state.recordStatus == RecordStatus.complete
                    ? WrapDisableMultiClick(
                        onTap: () {
                          context.read<RecordInputGlobalCubit>().deleteRecord();
                        },
                        child: Align(
                            alignment: Alignment.center,
                            child: Icon(Icons.delete,
                                color: Colors.white, size: 40.height)),
                      )
                    : const SizedBox(),
                state.recordStatus == RecordStatus.complete
                    ? WrapDisableMultiClick(
                        onTap: () {
                          context.read<RecordInputGlobalCubit>().recordAgain();
                        },
                        child: Align(
                            alignment: Alignment.center,
                            child: Icon(Icons.restart_alt_rounded,
                                color: Colors.white, size: 40.height)),
                      )
                    : const SizedBox(),
                state.recordStatus == RecordStatus.complete
                    ? WrapDisableMultiClick(
                        onTap: () {
                          context.read<RecordInputGlobalCubit>().sendRecord(
                              sendRecord: (recordData, fileName) {
                            switch (type) {
                              case ConversationType.adminVtuber:
                                context
                                    .read<ConversationVtuberCubit>()
                                    .sendVoiceMessage(
                                        recordData: recordData,
                                        fileName: fileName);
                              case ConversationType.adminOrder:
                                context
                                    .read<ConversationOrderCubit>()
                                    .sendVoiceMessage(
                                        recordData: recordData,
                                        fileName: fileName);
                              case ConversationType.adminOperation:
                              // NO CASE
                              case ConversationType.adminKitchen:
                              // NO CASE
                              case ConversationType.vtuberAdmin:
                              // NO CASE
                            }
                          });
                        },
                        child: Align(
                            alignment: Alignment.center,
                            child: Icon(Icons.send,
                                color: Colors.white, size: 40.height)),
                      )
                    : const SizedBox(),
                SizedBox(width: 8.width),
              ],
            );
          },
        ),
      ),
    );
  }
}
