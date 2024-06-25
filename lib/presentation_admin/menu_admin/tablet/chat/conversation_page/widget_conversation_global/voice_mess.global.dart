import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/voice_message_cubit/voice_message_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/record_player.global.dart';

import 'common.dart';

class VoiceMessGlobal extends StatelessWidget {
  final double maxWidth;
  final ItemConversation item;
  final bool isAnother;
  final ConversationType conversationType;
  const VoiceMessGlobal(
      {super.key,
      required this.maxWidth,
      required this.item,
      required this.isAnother,
      required this.conversationType});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.height,
      decoration: BoxDecoration(
        color: isAnother
            ? conversationType.getColor().otherVoiceBackground
            : conversationType.getColor().voiceBackground,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 8.width, right: 12.width),
            child: ControlButtons(
              isAnother: isAnother,
              conversationType: conversationType,
              player: context.read<VoiceMessageCubit>().player,
            ),
          ),
          // Text(this.key.toString()),
          StreamBuilder<PositionData>(
            stream: context.read<VoiceMessageCubit>().positionDataStream,
            builder: (context, snapshot) {
              final positionData = snapshot.data;
              return BuildSlider(
                widgetWidth: 86.width,
                duration: positionData?.duration ?? Duration.zero,
                position: positionData?.position ?? Duration.zero,
                isAnother: isAnother,
                conversationType: conversationType,
              );
              // return SeekBar(
              //   duration: positionData?.duration ?? Duration.zero,
              //   position: positionData?.position ?? Duration.zero,
              //   bufferedPosition: positionData?.bufferedPosition ?? Duration.zero,
              //   onChangeEnd: context.read<VoiceMessageCubit>().player.seek,
              // );
            },
          ),
        ],
      ),
    );
  }
}

class ControlButtons extends StatelessWidget {
  final AudioPlayer player;
  final bool isAnother;
  final ConversationType conversationType;

  const ControlButtons(
      {super.key,
      required this.isAnother,
      required this.conversationType,
      required this.player});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        StreamBuilder<PlayerState>(
          stream: player.playerStateStream,
          builder: (context, snapshot) {
            final playerState = snapshot.data;
            final processingState = playerState?.processingState;
            final playing = playerState?.playing;
            if (processingState == ProcessingState.loading ||
                processingState == ProcessingState.buffering) {
              return SizedBox(
                width: 26.height,
                height: 26.height,
                child: const CircularProgressIndicator(),
              );
            } else if (playing != true) {
              return WrapDisableMultiClick(
                onTap: player.play,
                child: Container(
                    width: 26.height,
                    height: 26.height,
                    decoration: BoxDecoration(
                      color: isAnother
                          ? conversationType
                              .getColor()
                              .otherVoiceBackgroundButton
                          : conversationType.getColor().voiceBackgroundButton,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Icon(
                      Icons.play_arrow,
                      size: 26.height,
                      color: isAnother
                          ? conversationType.getColor().otherVoiceButton
                          : conversationType.getColor().voiceButton,
                    )),
              );
            } else if (processingState != ProcessingState.completed) {
              return WrapDisableMultiClick(
                onTap: player.pause,
                child: Container(
                  width: 26.height,
                  height: 26.height,
                  decoration: BoxDecoration(
                    color: isAnother
                        ? conversationType.getColor().otherVoiceBackgroundButton
                        : conversationType.getColor().voiceBackgroundButton,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Icon(Icons.pause,
                      size: 26.height,
                      color: isAnother
                          ? conversationType.getColor().otherVoiceButton
                          : conversationType.getColor().voiceButton),
                ),
              );
            } else {
              return WrapDisableMultiClick(
                onTap: () async {
                  await player.seek(Duration.zero);
                  await player.stop();
                  player.play();
                },
                child: Container(
                  width: 26.height,
                  height: 26.height,
                  decoration: BoxDecoration(
                    color: isAnother
                        ? conversationType.getColor().otherVoiceBackgroundButton
                        : conversationType.getColor().voiceBackgroundButton,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Icon(Icons.replay,
                      size: 26.height,
                      color: isAnother
                          ? conversationType.getColor().otherVoiceButton
                          : conversationType.getColor().voiceButton),
                ),
              );
            }
          },
        ),
      ],
    );
  }
}

//----------------------

// class VoiceMessGlobal extends StatefulWidget {
//   final double maxWidth;
//   final ItemConversation item;
//   final bool isAnother;
//   final ConversationType conversationType;
//   const VoiceMessGlobal(
//       {super.key,
//       required this.maxWidth,
//       required this.item,
//       required this.isAnother,
//       required this.conversationType});

//   @override
//   State<VoiceMessGlobal> createState() => _VoiceMessGlobalState();
// }

// class _VoiceMessGlobalState extends State<VoiceMessGlobal>
//     with WidgetsBindingObserver {
//   final _player = AudioPlayer();

//   @override
//   void initState() {
//     super.initState();
//     ambiguate(WidgetsBinding.instance)!.addObserver(this);
//     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//       statusBarColor: Colors.black,
//     ));
//     _init();
//   }

//   Future<void> _init() async {
//     // Inform the operating system of our app's audio attributes etc.
//     // We pick a reasonable default for an app that plays speech.
//     final session = await AudioSession.instance;
//     await session.configure(const AudioSessionConfiguration.speech());
//     // Listen to errors during playback.
//     _player.playbackEventStream.listen((event) {},
//         onError: (Object e, StackTrace stackTrace) {
//       print('A stream error occurred: $e');
//     });
//     // Try to load audio from a source and catch any errors.
//     try {
//       // AAC example: https://dl.espressif.com/dl/audio/ff-16b-2c-44100hz.aac
//       await _player.setAudioSource(AudioSource.uri(Uri.parse(
//           "https://lapaz-bucket.s3.us-east-2.amazonaws.com/file_example_MP3_700KB.mp3")));
//     } on PlayerException catch (e) {
//       print("Error loading audio source: $e");
//     }
//   }

//   @override
//   void dispose() {
//     ambiguate(WidgetsBinding.instance)!.removeObserver(this);
//     // Release decoders and buffers back to the operating system making them
//     // available for other apps to use.
//     _player.dispose();
//     super.dispose();
//   }

//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     if (state == AppLifecycleState.paused) {
//       // Release the player's resources when not in use. We use "stop" so that
//       // if the app resumes later, it will still remember what position to
//       // resume from.
//       _player.stop();
//     }
//   }

//   /// Collects the data useful for displaying in a seek bar, using a handy
//   /// feature of rx_dart to combine the 3 streams of interest into one.
//   Stream<PositionData> get _positionDataStream =>
//       Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
//           _player.positionStream,
//           _player.bufferedPositionStream,
//           _player.durationStream,
//           (position, bufferedPosition, duration) => PositionData(
//               position, bufferedPosition, duration ?? Duration.zero));

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         // Display play/pause button and volume/speed sliders.
//         ControlButtons(_player),
//         // Display seek bar. Using StreamBuilder, this widget rebuilds
//         // each time the position, buffered position or duration changes.
//         StreamBuilder<PositionData>(
//           stream: _positionDataStream,
//           builder: (context, snapshot) {
//             final positionData = snapshot.data;
//             return SeekBar(
//               duration: positionData?.duration ?? Duration.zero,
//               position: positionData?.position ?? Duration.zero,
//               bufferedPosition: positionData?.bufferedPosition ?? Duration.zero,
//               onChangeEnd: _player.seek,
//             );
//           },
//         ),
//       ],
//     );
//   }
// }

// /// Displays the play/pause button and volume/speed sliders.
// class ControlButtons extends StatelessWidget {
//   final AudioPlayer player;

//   const ControlButtons(this.player, {Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         // Opens volume slider dialog
//         IconButton(
//           icon: const Icon(Icons.volume_up),
//           onPressed: () {
//             showSliderDialog(
//               context: context,
//               title: "Adjust volume",
//               divisions: 10,
//               min: 0.0,
//               max: 1.0,
//               value: player.volume,
//               stream: player.volumeStream,
//               onChanged: player.setVolume,
//             );
//           },
//         ),

//         /// This StreamBuilder rebuilds whenever the player state changes, which
//         /// includes the playing/paused state and also the
//         /// loading/buffering/ready state. Depending on the state we show the
//         /// appropriate button or loading indicator.
//         StreamBuilder<PlayerState>(
//           stream: player.playerStateStream,
//           builder: (context, snapshot) {
//             final playerState = snapshot.data;
//             final processingState = playerState?.processingState;
//             final playing = playerState?.playing;
//             if (processingState == ProcessingState.loading ||
//                 processingState == ProcessingState.buffering) {
//               return Container(
//                 margin: const EdgeInsets.all(8.0),
//                 width: 64.0,
//                 height: 64.0,
//                 child: const CircularProgressIndicator(),
//               );
//             } else if (playing != true) {
//               return IconButton(
//                 icon: const Icon(Icons.play_arrow),
//                 iconSize: 64.0,
//                 onPressed: player.play,
//               );
//             } else if (processingState != ProcessingState.completed) {
//               return IconButton(
//                 icon: const Icon(Icons.pause),
//                 iconSize: 64.0,
//                 onPressed: player.pause,
//               );
//             } else {
//               return IconButton(
//                 icon: const Icon(Icons.replay),
//                 iconSize: 64.0,
//                 onPressed: () => player.seek(Duration.zero),
//               );
//             }
//           },
//         ),
//         // Opens speed slider dialog
//         StreamBuilder<double>(
//           stream: player.speedStream,
//           builder: (context, snapshot) => IconButton(
//             icon: Text("${snapshot.data?.toStringAsFixed(1)}x",
//                 style: const TextStyle(fontWeight: FontWeight.bold)),
//             onPressed: () {
//               showSliderDialog(
//                 context: context,
//                 title: "Adjust speed",
//                 divisions: 10,
//                 min: 0.5,
//                 max: 1.5,
//                 value: player.speed,
//                 stream: player.speedStream,
//                 onChanged: player.setSpeed,
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
