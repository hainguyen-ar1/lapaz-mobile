import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'endcall_outside_state.dart';

class EndcallOutsideCubit extends Cubit<EndcallOutsideState> {
  EndcallOutsideCubit() : super(const EndcallOutsideState(endCall: false));
  endCallOutside() async {
    emit(const EndcallOutsideState(endCall: true));
    await Future.delayed(const Duration(seconds: 1));
    resetEndCall();
  }

  resetEndCall() {
    emit(const EndcallOutsideState(endCall: false));
  }
}
