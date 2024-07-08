import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/admin/get_list_motion.res.dart';
import 'package:lapaz/data/model/extra_route/idol_call_extra.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';

part 'call_idol_state.dart';

class CallIdolCubit extends Cubit<CallIdolState> {
  final CallRepo callRepo;
  final IdolCallExtra extra;
  CallIdolCubit({
    required this.callRepo,
    required this.extra,
  }) : super(CallIdolState(
            micOn: true,
            showMotion: false,
            callStatus: CallStatus.connecting,
            agoraToken: '',
            channelName: '',
            listMotion: const [],
            motionSelected: DataListMotion())) {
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
  getMotion() async {
    var res = await callRepo.getListMotion();
    res.when(success: (response) {
      emit(state.copyWith(listMotion: response.data ?? []));
      print('----get motion success ${response.data} ');
    }, error: (error) {
      print('----error get motion ${error.content} ');
    });
  }

  changeMotion({required DataListMotion motion}) {
    emit(state.copyWith(motionSelected: motion));
    callRepo.changeMotion(
        roomId: state.channelName,
        motionName: state.motionSelected.nameMotion ?? '');
  }

  void callAgora({
    required String channelName,
    required String agoraToken,
  }) {
    emit(CallIdolState(
        micOn: true,
        showMotion: false,
        agoraToken: agoraToken,
        channelName: channelName,
        callStatus: CallStatus.connecting,
        listMotion: const [],
        motionSelected: DataListMotion()));
    getMotion();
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
      print('---IDOL call api end call success');
    }, error: (error) {
      onError(error.content ?? '');
    });
    emit(state.copyWith(callStatus: CallStatus.end));
  }

  changeMic() {
    callRepo.changeMic(micOn: !state.micOn);
    emit(state.copyWith(micOn: !state.micOn));
  }

  showEmotion() {
    emit(state.copyWith(showMotion: !state.showMotion));
  }

}
