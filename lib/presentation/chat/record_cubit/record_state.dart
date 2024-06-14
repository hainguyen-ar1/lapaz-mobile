part of 'record_cubit.dart';

enum RecordStatus { recording, complete, sended }

class RecordState extends Equatable {
  final RecordStatus recordStatus;
  const RecordState({required this.recordStatus});

  @override
  List<Object> get props => [recordStatus];

  RecordState copyWith({
    RecordStatus? recordStatus,
  }) {
    return RecordState(
      recordStatus: recordStatus ?? this.recordStatus,
    );
  }
}
