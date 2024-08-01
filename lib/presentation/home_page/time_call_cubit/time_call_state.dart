part of 'time_call_cubit.dart';

class TimeCallState extends Equatable {
  final String time;
  final bool inCall;
  const TimeCallState({required this.time, required this.inCall});

  @override
  List<Object> get props => [time, inCall];

  TimeCallState copyWith({String? time, bool? inCall}) {
    return TimeCallState(
      time: time ?? this.time,
      inCall: inCall ?? this.inCall,
    );
  }
}
