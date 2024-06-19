import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/repositories/tablet_chat_repo.dart';
import 'package:lapaz/presentation/chat/voice/message_voice_cubit.dart';

class VoiceMess extends StatelessWidget {
  final ItemConversation item;
  final bool isAnother;
  const VoiceMess({super.key, required this.item, required this.isAnother});

  @override
  Widget build(BuildContext context) {
    print('---build voice ${item.id}');

    return BlocProvider(
      lazy: true,
      create: (context) => MessageVoiceCubit(
          tabletChatRepo: context.read<TabletChatRepo>(), item: item),
      child: Builder(builder: (context) {
        return Container(
          // constraints: BoxConstraints(maxWidth: 284.width),
          height: 48.height,
          width: 284.width,
          decoration: BoxDecoration(
              color: isAnother ? Colors.white : MyColor.primary500,
              borderRadius: BorderRadius.circular(24)),
          child: BlocBuilder<MessageVoiceCubit, MessageVoiceState>(
            buildWhen: (previous, current) => previous != current,
            builder: (context, state) {
              return state == MessageVoiceState.loading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Column(
                      children: [
                        Row(
                          children: [
                            StreamBuilder<PlayerState>(
                                stream: context
                                    .read<MessageVoiceCubit>()
                                    .playerController
                                    .onPlayerStateChanged,
                                builder: (context, snapshot) {
                                  return Padding(
                                    padding: EdgeInsets.only(left: 11.width),
                                    child: IconPlayVoiceMessage(
                                      isAnother: isAnother,
                                      onTap: () async {
                                        context
                                            .read<MessageVoiceCubit>()
                                            .playVideo();
                                      },
                                      isPlaying:
                                          snapshot.data == PlayerState.playing,
                                    ),
                                  );
                                }),
                            SizedBox(
                              width: 8.width,
                            ),
                            Expanded(
                              child:
                                  LayoutBuilder(builder: (context, constrain) {
                                var width = constrain.constrainWidth();
                                return AudioFileWaveforms(
                                  size: Size(width, 16.0),
                                  playerController: context
                                      .read<MessageVoiceCubit>()
                                      .playerController,
                                  enableSeekGesture: true,
                                  animationDuration:
                                      const Duration(milliseconds: 10),
                                  waveformType: WaveformType.fitWidth,
                                  waveformData: const [],
                                  playerWaveStyle: PlayerWaveStyle(
                                      waveThickness: 1,
                                      showSeekLine: false,
                                      fixedWaveColor: isAnother
                                          ? MyColor.primary500
                                          : Colors.white,
                                      spacing: 2,
                                      liveWaveColor: MyColor.neutral300),
                                );
                              }),
                            ),
                            Text('${item.id}'),
                            StreamBuilder<int>(
                                stream: context
                                    .read<MessageVoiceCubit>()
                                    .playerController
                                    .onCurrentDurationChanged,
                                builder: (context, snapshot) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 12.width),
                                    child: Text(
                                      Duration(
                                              milliseconds: snapshot.data ??
                                                  context
                                                      .read<MessageVoiceCubit>()
                                                      .playerController
                                                      .maxDuration)
                                          .display,
                                      style: MyTextStyle.body2.copyWith(
                                          color: isAnother
                                              ? MyColor.primary500
                                              : Colors.white),
                                    ),
                                  );
                                }),
                          ],
                        ),
                        Text(
                          (item.documentsVoice != null &&
                                  item.documentsVoice!.isNotEmpty)
                              ? item.documentsVoice![0]
                              : '',
                          style: MyTextStyle.weight400With(
                              size: 8.height, lineHeight: 10.height),
                        )
                      ],
                    );
            },
          ),
        );
      }),
    );
  }
}

class IconPlayVoiceMessage extends StatelessWidget {
  final bool isAnother;
  final Function onTap;
  final bool isPlaying;
  const IconPlayVoiceMessage(
      {super.key,
      required this.isAnother,
      required this.onTap,
      required this.isPlaying});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
      onTap: () {
        onTap();
      },
      child: Container(
        height: 26.height,
        width: 26.height,
        decoration: BoxDecoration(
          color: isAnother ? MyColor.primary500 : Colors.white,
          // color: MyColor.primary500,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Icon(isPlaying ? Icons.pause : Icons.play_arrow,
            color: isAnother ? Colors.white : MyColor.primary500,
            size: 20.height),
      ),
    );
  }
}
