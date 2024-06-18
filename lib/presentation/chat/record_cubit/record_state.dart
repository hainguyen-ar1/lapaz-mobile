part of 'record_cubit.dart';

enum RecordStatus { recording, complete, sended }

class RecordState extends Equatable {
  final RecordStatus recordStatus;
  final bool isPlaying;
  const RecordState({required this.recordStatus, required this.isPlaying});

  @override
  List<Object> get props => [recordStatus, isPlaying];

  RecordState copyWith({
    RecordStatus? recordStatus,
    bool? isPlaying,
  }) {
    return RecordState(
      recordStatus: recordStatus ?? this.recordStatus,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }
}
