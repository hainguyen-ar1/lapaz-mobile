import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/component/waveform/wave_form_progress_bar.dart';
import 'package:audioplayers/audioplayers.dart' as ap;
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_player_global_cubit/record_player_global_cubit.dart';

class RecordPlayerGlobal extends StatelessWidget {
  const RecordPlayerGlobal({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const PlayControlButton(),
        BlocBuilder<RecordPlayerGlobalCubit, RecordPlayerGlobalState>(
          buildWhen: (previous, current) =>
              previous.duration != current.duration ||
              previous.position != current.position,
          builder: (context, state) {
            return BuildSlider(
              widgetWidth: 86.width,
              duration: state.duration,
              position: state.position,
            );
          },
        ),
        // IconButton(
        //   icon: const Icon(Icons.delete, color: Color(0xFF73748D), size: 24),
        //   onPressed: () {
        //     if (context.read<RecordPlayerGlobalCubit>().audioPlayer.state ==
        //         ap.PlayerState.playing) {
        //       context.read<RecordPlayerGlobalCubit>().stop().then((value) {});
        //       // .then((value) => widget.onDelete());
        //     } else {
        //       // widget.onDelete();
        //     }
        //   },
        // ),
        SizedBox(
          width: 8.width,
        ),
        BlocBuilder<RecordPlayerGlobalCubit, RecordPlayerGlobalState>(
          buildWhen: (previous, current) =>
              previous.position != current.position ||
              previous.duration != current.duration,
          builder: (context, state) {
            Duration duration = state.duration - state.position;

            String formattedTime = formatDuration(duration);

            return Text(
              formattedTime,
              style: MyTextStyle.weight500With(
                      size: 14.height, lineHeight: 18.height)
                  .copyWith(color: MyColor.neutral400),
            );
          },
        ),
      ],
    );
  }
}

class BuildSlider extends StatelessWidget {
  final Duration duration;
  final Duration position;
  final double widgetWidth;
  const BuildSlider(
      {super.key,
      required this.duration,
      required this.position,
      required this.widgetWidth});

  @override
  Widget build(BuildContext context) {
    bool canSetValue = false;

    canSetValue = position.inMilliseconds > 0;
    canSetValue &= position.inMilliseconds < duration.inMilliseconds;

    return SizedBox(
        width: widgetWidth,
        height: 16.height,
        child: WaveformProgressbar(
          color: Colors.white,
          progressColor: MyColor.neutral400,
          progress: canSetValue
              ? position.inMilliseconds / duration.inMilliseconds
              : 0.0,
        )
        // child: Slider(
        //   activeColor: Theme.of(context).primaryColor,
        //   inactiveColor: Theme.of(context).colorScheme.secondary,
        //   onChanged: (v) {
        //     if (duration != null) {
        //       final position = v * duration.inMilliseconds;
        //       context
        //           .read<RecordPlayerGlobalCubit>()
        //           .audioPlayer
        //           .seek(Duration(milliseconds: position.round()));
        //       // audioPlayer.seek(Duration(milliseconds: position.round()));
        //     }
        //   },
        //   value: canSetValue && duration != null && position != null
        //       ? position.inMilliseconds / duration.inMilliseconds
        //       : 0.0,
        // ),
        );
  }
}

class PlayControlButton extends StatelessWidget {
  const PlayControlButton({super.key});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
      onTap: () {
        if (context.read<RecordPlayerGlobalCubit>().audioPlayer.state ==
            ap.PlayerState.playing) {
          context.read<RecordPlayerGlobalCubit>().pause();
        } else {
          context.read<RecordPlayerGlobalCubit>().play();
        }
      },
      child: BlocBuilder<RecordPlayerGlobalCubit, RecordPlayerGlobalState>(
        buildWhen: (previous, current) =>
            previous.isPlaying != current.isPlaying,
        builder: (context, state) {
          return Container(
            alignment: Alignment.center,
            child: Icon(
              state.isPlaying ? Icons.pause : Icons.play_arrow,
              // Icons.play_arrow,
              color: Colors.white,
              size: 40.height,
            ),
          );
        },
      ),
    );
  }
}
