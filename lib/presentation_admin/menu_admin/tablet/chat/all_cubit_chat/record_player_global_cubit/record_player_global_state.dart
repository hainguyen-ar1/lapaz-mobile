part of 'record_player_global_cubit.dart';

class RecordPlayerGlobalState extends Equatable {
  final Duration position;
  final Duration duration;
  final bool isPlaying;
  const RecordPlayerGlobalState({
    required this.position,
    required this.duration,
    required this.isPlaying,
  });

  @override
  List<Object> get props => [position, duration, isPlaying];

  RecordPlayerGlobalState copyWith({
    Duration? position,
    Duration? duration,
    bool? isPlaying,
  }) {
    return RecordPlayerGlobalState(
      position: position ?? this.position,
      duration: duration ?? this.duration,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }
}
