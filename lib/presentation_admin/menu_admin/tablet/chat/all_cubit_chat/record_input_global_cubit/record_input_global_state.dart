part of 'record_input_global_cubit.dart';

class RecordInputGlobalState extends Equatable {
  final RecordStatus recordStatus;
  final bool isPlaying;
  final RecordState recordState;
  final int recordDuration;
  final Amplitude amplitude;
  final String pathRecord;
  final Uint8List recordData;
  final String fileName;
  final List<double> amliWaveform;
  const RecordInputGlobalState(
      {required this.recordStatus,
      required this.isPlaying,
      required this.recordState,
      required this.recordDuration,
      required this.amplitude,
      required this.pathRecord,
      required this.recordData,
      required this.amliWaveform,
      required this.fileName});

  @override
  List<Object> get props => [
        recordStatus,
        isPlaying,
        recordState,
        recordDuration,
        amplitude,
        pathRecord,
        recordData,
        amliWaveform,
        fileName
      ];

  RecordInputGlobalState copyWith(
      {RecordStatus? recordStatus,
      bool? isPlaying,
      RecordState? recordState,
      int? recordDuration,
      Amplitude? amplitude,
      String? pathRecord,
      Uint8List? recordData,
      List<double>? amliWaveform,
      String? fileName}) {
    return RecordInputGlobalState(
        recordStatus: recordStatus ?? this.recordStatus,
        isPlaying: isPlaying ?? this.isPlaying,
        recordState: recordState ?? this.recordState,
        recordDuration: recordDuration ?? this.recordDuration,
        amplitude: amplitude ?? this.amplitude,
        pathRecord: pathRecord ?? this.pathRecord,
        recordData: recordData ?? this.recordData,
        amliWaveform: amliWaveform ?? this.amliWaveform,
        fileName: fileName ?? this.fileName);
  }
}
