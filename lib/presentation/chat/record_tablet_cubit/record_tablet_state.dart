part of 'record_tablet_cubit.dart';

enum RecordStatus { recording, complete, sended }

class RecordTabletState extends Equatable {
  final RecordStatus recordStatus;
  final bool isPlaying;
  const RecordTabletState(
      {required this.recordStatus, required this.isPlaying});

  @override
  List<Object> get props => [recordStatus, isPlaying];

  RecordTabletState copyWith({
    RecordStatus? recordStatus,
    bool? isPlaying,
  }) {
    return RecordTabletState(
      recordStatus: recordStatus ?? this.recordStatus,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }
}
