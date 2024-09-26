import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/presentation/chat/record_tablet_cubit/record_tablet_cubit.dart';
import 'package:lapaz/presentation/chat/tablet_conversation_cubit/tablet_conversation_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_kitchen_cubit/conversation_kitchen_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_operation_cubit/conversation_operation_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_order_cubit/conversation_order_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_vtuber_cubit/conversation_vtuber_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_player_global_cubit/record_player_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/record_player.global.dart';

class RecordInputGlobal extends StatelessWidget {
  final ConversationType type;
  final double widthRecordInput;
  const RecordInputGlobal(
      {super.key, required this.type, required this.widthRecordInput});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.height,
      // width: 396.width,
      decoration: BoxDecoration(
        color: type.getColor().voiceBackground,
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
                (state.recordStatus == RecordStatus.recording)
                    ? BlocBuilder<RecordInputGlobalCubit,
                        RecordInputGlobalState>(
                        buildWhen: (previous, current) =>
                            previous.recordDuration != current.recordDuration,
                        builder: (context, state) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(state.recordDuration.toDuration()),
                          );
                        },
                      )
                    : const SizedBox(),
                Expanded(
                  child: state.recordStatus == RecordStatus.recording
                      ? BlocBuilder<RecordInputGlobalCubit,
                          RecordInputGlobalState>(
                          buildWhen: (previous, current) =>
                              previous.recordDuration !=
                                  current.recordDuration ||
                              previous.amplitude != current.amplitude ||
                              previous.amliWaveform != current.amliWaveform,
                          builder: (context, state) {
                            // return Text(
                            //     'duration ${state.recordDuration} amli ${state.amplitude.current} amli max ${state.amplitude.max}');
                            return WaveformWidget(
                                amliWaveform: state.amliWaveform);
                          },
                        )
                      : state.recordStatus == RecordStatus.complete
                          ? Row(
                              children: [
                                SizedBox(
                                  width: widthRecordInput,
                                  height: 56.height,
                                  child: BlocProvider(
                                    lazy: false,
                                    create: (context) =>
                                        RecordPlayerGlobalCubit(
                                            source: context
                                                .read<RecordInputGlobalCubit>()
                                                .state
                                                .pathRecord),
                                    // source:
                                    //     'https://lapaz-bucket.s3.us-east-2.amazonaws.com/lapaz_rj4mo_1718880102043.m4a'),
                                    child: RecordPlayerGlobal(
                                      type: type,
                                    ),
                                  ),
                                ),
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
                                context
                                    .read<ConversationOperationCubit>()
                                    .sendVoiceMessage(
                                        recordData: recordData,
                                        fileName: fileName);
                              case ConversationType.adminKitchen:
                                context
                                    .read<ConversationKitchenCubit>()
                                    .sendVoiceMessage(
                                        recordData: recordData,
                                        fileName: fileName);
                              case ConversationType.vtuberAdmin:
                              // NO CASE
                              case ConversationType.customer:
                                print('----send recored customer');
                                context
                                    .read<TabletConversationCubit>()
                                    .sendVoiceMessage(
                                        recordData: recordData,
                                        fileName: fileName);
                              //#webC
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

class WaveformWidget extends StatelessWidget {
  final List<double> amliWaveform;
  final ScrollController _scrollController = ScrollController();
  WaveformWidget({super.key, required this.amliWaveform});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToEnd();
    });
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      controller: _scrollController,
      child: Row(
        children: amliWaveform.map((value) {
          // Chuẩn hóa giá trị từ -100 đến 0 thành 0 đến 1
          // double normalizedValue = (value + 100) / 100;
          return Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Container(
              width: 2,
              height: 50 * value,

              decoration: BoxDecoration(
                color: MyColor.neutral200,
                borderRadius: BorderRadius.circular(10),
              ),
              // Khoảng cách giữa các container
            ),
          );
        }).toList(),
      ),
    );
  }

  void _scrollToEnd() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
      );
    }
  }
}
