import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/call_repo.dart';

part 'customer_call_state.dart';

class CustomerCallCubit extends Cubit<CustomerCallState> {
  final CallRepo callRepo;
  CustomerCallCubit({required this.callRepo})
      : super(const CustomerCallState(
            micOn: true, cameraOn: true, callEnd: false));

  void call() {
    emit(const CustomerCallState(micOn: true, cameraOn: true, callEnd: false));
    callRepo.listenConnecting("", "10");
  }

  void endCall() {
    callRepo.endCall();
    emit(state.copyWith(callEnd: true));
  }

  void changeMic() {
    callRepo.changeMic(micOn: !state.micOn);
    emit(state.copyWith(micOn: !state.micOn));
  }

  void changeCamera() {
    callRepo.changeCamera(cameraOn: !state.cameraOn);
    emit(state.copyWith(cameraOn: !state.cameraOn));
  }
}
