import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';

part 'call_admin_state.dart';

class CallAdminCubit extends Cubit<CallAdminState> {
  final AdminRepo adminRepo;
  final CallRepo callRepo;
  CallAdminCubit({required this.adminRepo, required this.callRepo})
      : super(const CallAdminState(
            micOn: true,
            callStatus: CallStatus.connecting,
            agoraToken: '',
            channelName: ''));
  checkJoinCall(
      {required Function(String, String) onSuccess,
      required Function(String) onErr,
      required String tabletId}) async {
    var res = await callRepo.joinCallServer(tabletId: tabletId);
    res.when(success: (response) {
      emit(state.copyWith(
          channelName: '${response.data?.channelName}',
          agoraToken: response.data?.agoraToken ?? ''));
      onSuccess(
          '${response.data?.channelName}', response.data?.agoraToken ?? '');
    }, error: (error) {
      onErr(error.content ?? '');
    });
  }

  void callAgora({
    required String channelName,
    required String agoraToken,
  }) {
    emit(CallAdminState(
        micOn: true,
        agoraToken: agoraToken,
        channelName: channelName,
        callStatus: CallStatus.connecting));
    callRepo.listenConnecting(
        token: agoraToken,
        channelName: channelName,
        onSuccess: (connect) {
          emit(state.copyWith(
              callStatus: connect ? CallStatus.connected : CallStatus.end));
        });
  }

  void endCall(
      {required Function onSuccess, required Function(String) onError}) async {
    callRepo.endCallAgora();
    var res = await callRepo.endCall(channelName: state.channelName);
    res.when(success: (response) {
      onSuccess();
      print('---Admin call api end call success');
    }, error: (error) {
      onError(error.content ?? '');
    });
    emit(state.copyWith(callStatus: CallStatus.end));
  }

  changeMic() {
    callRepo.changeMic(micOn: !state.micOn);
    emit(state.copyWith(micOn: !state.micOn));
  }
}
