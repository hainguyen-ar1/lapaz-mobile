import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/extra_route/idol_call_extra.dart';
import 'package:lapaz/data/repositories/call_repo.dart';

part 'call_idol_state.dart';

class CallIdolCubit extends Cubit<CallIdolState> {
  final CallRepo callRepo;
  final IdolCallExtra extra;
  CallIdolCubit({
    required this.callRepo,
    required this.extra,
  }) : super(const CallIdolState(
            micOn: true, callEnd: true, agoraToken: '', channelName: '')) {
    callAgora(channelName: extra.channelName, agoraToken: extra.agoraToken);
  }

  // joinCall({Function(String)? onErr, required String tabletId}) async {
  //   var res = await callRepo.joinCallServer(tabletId: tabletId);
  //   res.when(success: (response) {
  //     callAgora(
  //         channelName: '${response.data?.channelName}',
  //         agoraToken: response.data?.agoraToken ?? '');
  //   }, error: (error) {
  //     print('----error join call ${error.content} ');
  //     // onErr(error.content ?? '');
  //   });
  // }

  void callAgora({required String channelName, required String agoraToken}) {
    emit(CallIdolState(
        micOn: true,
        callEnd: false,
        agoraToken: agoraToken,
        channelName: channelName));
    callRepo.listenConnecting(token: agoraToken, channelName: channelName);
  }

  void endCall(
      {required Function onSuccess, required Function(String) onError}) async {
    callRepo.endCallAgora();
    var res = await callRepo.endCall(channelName: state.channelName);
    res.when(success: (response) {
      onSuccess();
      print('---IDOL call api end call success');
    }, error: (error) {
      onError(error.content ?? '');
    });
    emit(state.copyWith(callEnd: true));
  }

  changeMic() {
    callRepo.changeMic(micOn: !state.micOn);
    emit(state.copyWith(micOn: !state.micOn));
  }
}
