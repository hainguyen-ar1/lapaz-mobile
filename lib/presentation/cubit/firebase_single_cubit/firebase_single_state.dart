part of 'firebase_single_cubit.dart';

class FirebaseSingleState extends Equatable {
  final int idolCallSession;
  const FirebaseSingleState({required this.idolCallSession});

  @override
  List<Object> get props => [idolCallSession];

  FirebaseSingleState copyWith({
    int? idolCallSession,
  }) {
    return FirebaseSingleState(
      idolCallSession: idolCallSession ?? this.idolCallSession,
    );
  }
}
