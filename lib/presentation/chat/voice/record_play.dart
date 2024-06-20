import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/presentation/chat/record_tablet_cubit/record_tablet_cubit.dart';

class RecordPlayer extends StatelessWidget {
  const RecordPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Expanded(
          // AudioFileWaveforms(
          //               size: Size(width, 16.0),
          //               playerController: bloc.playerController,
          //               enableSeekGesture: true,
          //               animationDuration: const Duration(milliseconds: 10),
          //               waveformType: WaveformType.fitWidth,
          //               waveformData: const [],
          //               playerWaveStyle: const PlayerWaveStyle(
          //                   waveThickness: 1,
          //                   showSeekLine: false,
          //                   fixedWaveColor: Colors.white,
          //                   spacing: 2,
          //                   liveWaveColor: MyColor.neutralDivider),
          //             )
          child: AudioFileWaveforms(
            size: Size(double.infinity, 50.height),
            playerController:
                context.read<RecordTabletCubit>().playerController,
            enableSeekGesture: true,
            animationDuration: const Duration(milliseconds: 10),
            waveformType: WaveformType.fitWidth,
            waveformData: const [],
            playerWaveStyle: const PlayerWaveStyle(
                waveThickness: 1,
                showSeekLine: false,
                fixedWaveColor: Colors.white,
                spacing: 2,
                liveWaveColor: MyColor.neutralDivider),
          ),
        );
      },
    );
  }
}
