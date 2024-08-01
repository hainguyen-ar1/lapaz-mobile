import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'time_call_state.dart';

class TimeCallCubit extends Cubit<TimeCallState> {
  TimeCallCubit() : super(const TimeCallState(time: '00:00:00', inCall: false));

  Timer? _timer;
  int _elapsedSeconds = 0;

  void startTimer() {
    emit(state.copyWith(inCall: true));
    _elapsedSeconds = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _elapsedSeconds++;
      emit(state.copyWith(time: _formatTime(_elapsedSeconds)));
    });
  }

  void endTimer() {
    emit(state.copyWith(time: '00:00', inCall: false));
    _timer?.cancel();
  }

  String _formatTime(int seconds) {
    final hours = (seconds ~/ 3600).toString().padLeft(2, '0');
    final minutes = ((seconds % 3600) ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$secs';
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
