import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:path_provider/path_provider.dart';

part 'record_tablet_state.dart';

class RecordTabletCubit extends Cubit<RecordTabletState> {
  late RecorderController recorderController;
  late PlayerController playerController;
  late Directory directory;
  late String? recordPath = "";
  String unique = genUid(length: 5);
  RecordTabletCubit()
      : super(const RecordTabletState(
            recordStatus: RecordStatus.sended, isPlaying: false)) {
    initRecorder();
  }
  void initRecorder() async {
    directory = await getApplicationDocumentsDirectory();
    recordPath = "";
    playerController = PlayerController();
    recorderController = RecorderController()
      ..androidEncoder = AndroidEncoder.aac
      ..androidOutputFormat = AndroidOutputFormat.mpeg4
      ..iosEncoder = IosEncoder.kAudioFormatMPEG4AAC
      ..sampleRate = 44100;
  }

  void dispose() {
    recorderController.dispose();
    super.close();
  }

  startRecord() async {
    emit(
        state.copyWith(recordStatus: RecordStatus.recording, isPlaying: false));
    await recorderController.record(
        path:
            "${directory.path}/lapaz_${unique}_${DateTime.now().millisecondsSinceEpoch}.m4a");
  }

  stopRecord() async {
    emit(state.copyWith(recordStatus: RecordStatus.complete));
    recorderController.reset();

    recordPath = await recorderController.stop(false);

    if (recordPath != null && recordPath!.isNotEmpty) {
      debugPrint('---path: $recordPath');
      debugPrint("---Recorded file size: ${File(recordPath!).lengthSync()}");
      await playerController.extractWaveformData(path: recordPath!);
      playerController.dispose();
      playerController = PlayerController();
      await playerController.extractWaveformData(path: recordPath!);
      await playerController.preparePlayer(
        path: recordPath!,
        shouldExtractWaveform: true,
        noOfSamples: 100,
        volume: 1.0,
      );
    }
  }

  deleteRecord() async {
    emit(state.copyWith(isPlaying: false));
    emit(state.copyWith(recordStatus: RecordStatus.sended));
    recorderController.reset();
  }

  sendRecord({required Function(String) path}) async {
    emit(state.copyWith(isPlaying: false));
    emit(state.copyWith(recordStatus: RecordStatus.sended));
    if (recordPath != null && recordPath!.isNotEmpty) {
      path(recordPath!);
    }

    recorderController.reset();
  }

  recordAgain() async {
    emit(state.copyWith(isPlaying: false));
    emit(state.copyWith(recordStatus: RecordStatus.recording));
    recorderController.reset();
    await recorderController.record(
        path:
            "${directory.path}/lapaz_${unique}_${DateTime.now().millisecondsSinceEpoch}.m4a");
  }

  playPreviewRecord() async {
    if (state.isPlaying) {
      emit(state.copyWith(isPlaying: !state.isPlaying));
      playerController.pausePlayer();
    } else {
      emit(state.copyWith(isPlaying: !state.isPlaying));
      playerController.startPlayer(
          finishMode: FinishMode.pause, forceRefresh: true);
    }
    // }
  }
}
