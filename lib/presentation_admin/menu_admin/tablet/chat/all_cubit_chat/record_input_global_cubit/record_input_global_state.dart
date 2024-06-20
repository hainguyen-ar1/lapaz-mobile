part of 'record_input_global_cubit.dart';

class RecordInputGlobalState extends Equatable {
  final RecordStatus recordStatus;
  final bool isPlaying;
  final RecordState recordState;
  final int recordDuration;
  final Amplitude amplitude;
  const RecordInputGlobalState({
    required this.recordStatus,
    required this.isPlaying,
    required this.recordState,
    required this.recordDuration,
    required this.amplitude,
  });

  @override
  List<Object> get props => [
        recordStatus,
        isPlaying,
        recordState,
        recordDuration,
        amplitude,
      ];

  RecordInputGlobalState copyWith({
    RecordStatus? recordStatus,
    bool? isPlaying,
    RecordState? recordState,
    int? recordDuration,
    Amplitude? amplitude,
  }) {
    return RecordInputGlobalState(
      recordStatus: recordStatus ?? this.recordStatus,
      isPlaying: isPlaying ?? this.isPlaying,
      recordState: recordState ?? this.recordState,
      recordDuration: recordDuration ?? this.recordDuration,
      amplitude: amplitude ?? this.amplitude,
    );
  }
}
