import 'dart:async';
import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/presentation/chat/record_tablet_cubit/record_tablet_cubit.dart';
import 'package:record/record.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/platform/audio_recorder_io.dart'
    if (dart.library.html) 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/platform/audio_recorder_web.dart'
    if (dart.library.io) 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/platform/audio_recorder_io.dart'
    as record_platform;

part 'record_input_global_state.dart';

class RecordInputGlobalCubit extends Cubit<RecordInputGlobalState>
    with record_platform.AudioRecorderMixin {
  final ConversationType type;
  late Timer? timer;
  late final AudioRecorder audioRecorder;
  StreamSubscription<RecordState>? recordSub;
  StreamSubscription<Amplitude>? amplitudeSub;

  RecordInputGlobalCubit({required this.type})
      : super(
          RecordInputGlobalState(
              recordStatus: RecordStatus.sended,
              isPlaying: false,
              recordState: RecordState.stop,
              recordDuration: 0,
              amplitude: Amplitude(current: 0.0, max: 0.0),
              pathRecord: '',
              recordData: Uint8List(0),
              fileName: '',
              amliWaveform: const []),
        ) {
    initRecord();
  }

  double normalizeValue(double value) {
    const double minValue = -100.0;
    const double maxValue = 0.0;

    double normalized = (value - minValue) / (maxValue - minValue);
    return double.parse(normalized.toStringAsFixed(3));
  }

  initRecord() async {
    timer = Timer(Duration.zero, () {
      print('---init timer');
    });
    audioRecorder = AudioRecorder();

    recordSub = audioRecorder.onStateChanged().listen((recordState) {
      updateRecordState(recordState);
    });

    amplitudeSub = audioRecorder
        .onAmplitudeChanged(const Duration(milliseconds: 300))
        .listen((amp) {
      emit(state.copyWith(
          amplitude: amp,
          amliWaveform:
              List.from([...state.amliWaveform, normalizeValue(amp.current)])));
    });
  }

  @override
  Future<void> close() {
    recordSub?.cancel();
    amplitudeSub?.cancel();
    audioRecorder.cancel();
    timer?.cancel();

    return super.close();
  }

  Future<void> start() async {
    try {
      if (await audioRecorder.hasPermission()) {
        const encoder = AudioEncoder.aacLc;

        if (!await isEncoderSupported(encoder)) {
          return;
        }

        final devs = await audioRecorder.listInputDevices();
        print(devs.toString());

        // const config = RecordConfig(encoder: encoder, numChannels: 1);
        const config = RecordConfig(
          encoder: AudioEncoder.opus, // Thay đổi encoder sang Opus
          sampleRate: 44100, // Đặt sample rate
          bitRate: 64000, // Đặt bit rate
          numChannels: 1, // Mono
        );

        emit(state.copyWith(
            recordStatus: RecordStatus.recording, isPlaying: false));
        // Record to file
        await recordFile(audioRecorder, config);

        // Record to stream
        // await recordStream(_audioRecorder, config);

        emit(state.copyWith(recordDuration: 0));
        startTimer();
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> stop() async {
    final path = await audioRecorder.stop();
    emit(state.copyWith(pathRecord: path));
    emit(state.copyWith(recordStatus: RecordStatus.complete));
    if (path != null) {
      // onStop(path);
      print('---on stop - path: $path');

      downloadWebData(
          path: path,
          onSucess: (data, fileName) {
            emit(state.copyWith(recordData: data, fileName: fileName));
          });
    }
  }

  Future<void> pause() => audioRecorder.pause();

  Future<void> resume() => audioRecorder.resume();

  Future<bool> isEncoderSupported(AudioEncoder encoder) async {
    final isSupported = await audioRecorder.isEncoderSupported(
      encoder,
    );

    if (!isSupported) {
      print('---${encoder.name} is not supported on this platform.');
      print('---supported encoders are:');

      for (final e in AudioEncoder.values) {
        if (await audioRecorder.isEncoderSupported(e)) {
          print('--- ${encoder.name}');
        }
      }
    }

    return isSupported;
  }

  void updateRecordState(RecordState recordState) {
    changeRecordState(recordState: recordState);

    switch (recordState) {
      case RecordState.pause:
        timer?.cancel();
        break;
      case RecordState.record:
        startTimer();
        break;
      case RecordState.stop:
        timer?.cancel();
        emit(state.copyWith(recordDuration: 0));
        break;
    }
  }

  changeRecordState({required RecordState recordState}) async {
    emit(state.copyWith(recordState: recordState));
  }

  void startTimer() {
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      emit(state.copyWith(recordDuration: state.recordDuration + 1));
    });
  }

  startRecord() async {
    emit(
        state.copyWith(recordStatus: RecordStatus.recording, isPlaying: false));
  }

  stopRecord() async {
    emit(state.copyWith(recordStatus: RecordStatus.complete));
  }

  deleteRecord() async {
    emit(state.copyWith(recordStatus: RecordStatus.sended, amliWaveform: []));
    // close();
  }

  sendRecord(
      {required Function(Uint8List int8listData, String fileName)
          sendRecord}) async {
    sendRecord(state.recordData, state.fileName);
    emit(state.copyWith(recordStatus: RecordStatus.sended, amliWaveform: []));
    print('---send record : ${state.fileName}');
  }

  recordAgain() async {
    emit(
        state.copyWith(recordStatus: RecordStatus.recording, amliWaveform: []));
    start();
  }

  playPreviewRecord() async {
    emit(state.copyWith(isPlaying: !state.isPlaying));
  }
}
