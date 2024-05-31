import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/repositories/call_repo.dart';

part 'customer_call_state.dart';

class CustomerCallCubit extends Cubit<CustomerCallState> {
  final CallRepo callRepo;
  CustomerCallCubit({required this.callRepo})
      : super(const CustomerCallState(
            micOn: true,
            cameraOn: true,
            callEnd: false,
            agoraToken: '',
            channelName: ''));

  startCall({required Function(String) onError}) async {
    var res = await callRepo.startCall();
    res.when(success: (response) async {
      var resJoinCall =
          await callRepo.joinCall('${response.data?.channelName}');
      resJoinCall.when(success: (response) {
        call(
            channelName: '${response.data?.channelName}',
            agoraToken: response.data?.agoraToken ?? '');
      }, error: (error) {
        onError(error.title ?? '');
      });
    }, error: (error) {
      onError(error.title ?? '');
    });
  }

  void call({required String channelName, required String agoraToken}) {
    emit(CustomerCallState(
        micOn: true,
        cameraOn: true,
        callEnd: false,
        agoraToken: agoraToken,
        channelName: channelName));
    callRepo.listenConnecting(token: agoraToken, channelName: channelName);
  }

  void endCall({required Function(String) onError}) async {
    callRepo.endCallAgora();
    var res = await callRepo.endCall(channelName: state.channelName);
    res.when(success: (response) {
      debugPrint('---call api end call success');
    }, error: (error) {
      onError(error.title ?? '');
    });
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
