import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/presentation/chat/record_tablet_cubit/record_tablet_cubit.dart';
import 'package:lapaz/presentation/chat/tablet_conversation_cubit/tablet_conversation_cubit.dart';
import 'package:lapaz/presentation/chat/voice/record_play.dart';

class RecordInput extends StatelessWidget {
  const RecordInput({super.key});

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
          child: BlocBuilder<RecordTabletCubit, RecordTabletState>(
            buildWhen: (previous, current) =>
                previous.recordStatus != current.recordStatus,
            builder: (context, state) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  state.recordStatus == RecordStatus.complete
                      ? WrapDisableMultiClick(
                          onTap: () {
                            context
                                .read<RecordTabletCubit>()
                                .playPreviewRecord();
                          },
                          child:
                              BlocBuilder<RecordTabletCubit, RecordTabletState>(
                            buildWhen: (previous, current) =>
                                previous.isPlaying != current.isPlaying,
                            builder: (context, state) {
                              return Icon(
                                state.isPlaying
                                    ? Icons.pause
                                    : Icons.play_arrow,
                                // Icons.play_arrow,
                                color: Colors.white,
                                size: 40.height,
                              );
                            },
                          ),
                        )
                      : const SizedBox(),
                  Expanded(
                    child: state.recordStatus == RecordStatus.recording
                        ? AudioWaveforms(
                            enableGesture: true,
                            size: Size(double.infinity, 50.height),
                            recorderController: context
                                .read<RecordTabletCubit>()
                                .recorderController,
                            waveStyle: WaveStyle(
                              waveColor: Colors.white,
                              waveThickness: 1,
                              extendWaveform: true,
                              durationLinesHeight: 40.height,
                              spacing: 2,
                              showMiddleLine: false,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.0),
                              color: MyColor.primary500,
                            ),
                            padding: EdgeInsets.only(left: 10.width),
                            margin: EdgeInsets.symmetric(horizontal: 15.width),
                          )
                        : state.recordStatus == RecordStatus.complete
                            ? const RecordPlayer()
                            : const SizedBox(),
                  ),
                  StreamBuilder<int>(
                      stream: context
                          .read<RecordTabletCubit>()
                          .playerController
                          .onCurrentDurationChanged,
                      builder: (context, snapshot) {
                        return Text(
                          Duration(
                                  milliseconds: snapshot.data ??
                                      context
                                          .read<RecordTabletCubit>()
                                          .playerController
                                          .maxDuration)
                              .display,
                          style:
                              MyTextStyle.body2.copyWith(color: Colors.white),
                        );
                      }),
                  state.recordStatus == RecordStatus.recording
                      ? WrapDisableMultiClick(
                          onTap: () {
                            context.read<RecordTabletCubit>().stopRecord();
                          },
                          child: Align(
                              alignment: Alignment.center,
                              child: Icon(Icons.stop,
                                  color: Colors.white, size: 50.height)),
                        )
                      : const SizedBox(),
                  state.recordStatus == RecordStatus.complete
                      ? WrapDisableMultiClick(
                          onTap: () {
                            context.read<RecordTabletCubit>().deleteRecord();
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
                            context.read<RecordTabletCubit>().recordAgain();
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
                            context.read<RecordTabletCubit>().sendRecord(
                                path: (path) {
                              context
                                  .read<TabletConversationCubit>()
                                  .sendVoice(path: path);
                            });
                          },
                          child: Align(
                              alignment: Alignment.center,
                              child: Icon(Icons.send,
                                  color: Colors.white, size: 40.height)),
                        )
                      : const SizedBox(),
                ],
              );
            },
          ),
        ));
  }
}
