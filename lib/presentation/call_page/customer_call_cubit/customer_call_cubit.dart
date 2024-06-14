import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/call_repo.dart';

part 'customer_call_state.dart';

class CustomerCallCubit extends Cubit<CustomerCallState> {
  final CallRepo callRepo;
  CustomerCallCubit({required this.callRepo})
      : super(const CustomerCallState(
            micOn: true,
            cameraOn: true,
            callStatus: CallStatus.connecting,
            agoraToken: '',
            channelName: ''));

  startCall(
      {required Function(String) onError,
      required Function(String) onSuccess,
      required String tabletId}) async {
    var res = await callRepo.startCall();
    res.when(success: (response) async {
      onSuccess('${response.data?.channelName}');
      callAgora(
          channelName: '${response.data?.channelName}',
          agoraToken: response.data?.agoraToken ?? '');
    }, error: (error) {
      onError(error.content ?? '');
    });
  }

  void callAgora({required String channelName, required String agoraToken}) {
    emit(CustomerCallState(
        micOn: true,
        cameraOn: true,
        callStatus: CallStatus.connecting,
        agoraToken: agoraToken,
        channelName: channelName));
    callRepo.listenConnecting(
        token: agoraToken,
        channelName: channelName,
        onSuccess: (connect) {
          emit(state.copyWith(
              callStatus: connect ? CallStatus.connected : CallStatus.end));
        });
  }

  void endCall({required Function(String) onError}) async {
    callRepo.endCallAgora();
    var res = await callRepo.endCall(channelName: state.channelName);
    res.when(success: (response) {
      debugPrint('---call api end call success');
    }, error: (error) {
      onError(error.content ?? '');
    });
    emit(state.copyWith(callStatus: CallStatus.end));
  }

  void changeMic() {
    callRepo.changeMic(micOn: !state.micOn);
    emit(state.copyWith(micOn: !state.micOn));
  }

  void changeCamera() {
    callRepo.changeCamera(cameraOn: !state.cameraOn);
    emit(state.copyWith(cameraOn: !state.cameraOn));
  }
  void backHome() {
    emit(state.copyWith(callStatus: CallStatus.connecting));
  }
}
