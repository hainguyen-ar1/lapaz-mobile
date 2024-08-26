import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/admin/get_list_motion.res.dart';
import 'package:lapaz/data/model/call/room_call.res.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';

part 'call_admin_state.dart';

class CallAdminCubit extends Cubit<CallAdminState> {
  final AdminRepo adminRepo;
  final CallRepo callRepo;
  final Function onEndCall;
  final CollectionReference _collectionRoom =
      FirebaseFirestore.instance.collection('calls');
  CallAdminCubit({
    required this.adminRepo,
    required this.callRepo,
    required this.onEndCall,
  }) : super(CallAdminState(
            micOn: true,
            callStatus: CallStatus.connecting,
            agoraToken: '',
            channelName: '',
            listMotion: const [],
            motionSelected: DataListMotion(),
            showMotion: false,
            tabletIdFirebase: '',
            listUserInRoom: const [],
            listChange: 1)) {
    getMotion();

    callRepo.userLocalUid.listen((event) {
      callRepo.updateUidFirebase(uid: event ?? 0, channel: state.channelName);
    });
    callRepo.partnerRemoteUid.listen((event) {
      List<int> newList = List.from(state.listUserInRoom);
      newList.add(event ?? 0);
      emit(state.copyWith(
          listUserInRoom: newList, listChange: state.listChange + 1));
    });

    callRepo.userLeave.listen((event) {
      var list = state.listUserInRoom;
      list.remove(event);
      emit(state.copyWith(
          listUserInRoom: list, listChange: state.listChange + 1));

      if ('$event' == state.tabletIdFirebase) {
        print('----listen tablet leave and end call');
        endCall(
            onSuccess: () {
              onEndCall();
            },
            onError: (error) {});
      }
    });
  }

  @override
  Future<void> close() {
    callRepo.endCallAgora();
    endCall(onSuccess: () {}, onError: (error) {});
    return super.close();
  }

  Stream<RoomCallFirebase> listenRoomFirebase({required String roomId}) {
    return _collectionRoom
        .doc(roomId)
        .withConverter(
            fromFirestore: (snapshot, option) =>
                RoomCallFirebase.fromJson(snapshot.data() ?? {}),
            toFirestore: (value, option) => value.toJson())
        .snapshots()
        .map((event) {
      return event.data() ?? RoomCallFirebase();
    });
  }

  getMotion() async {
    var res = await callRepo.getListMotion();
    res.when(success: (response) {
      emit(state.copyWith(listMotion: response.data ?? []));
      print('----get motion success ${response.data} ');
    }, error: (error) {
      print('----error get motion ${error.content} ');
    });
  }

  showEmotion() {
    emit(state.copyWith(showMotion: !state.showMotion));
  }

  changeMotion({required DataListMotion motion}) {
    emit(state.copyWith(motionSelected: motion));
    callRepo.changeMotion(
        roomId: state.channelName,
        motionId: state.motionSelected.id ?? -1);
  }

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
    emit(state.copyWith(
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
    listenRoomFirebase(roomId: channelName).listen((event) {
      emit(state.copyWith(
        tabletIdFirebase: event.agoraUidTablet,
      ));
    });

    Future.delayed(const Duration(seconds: 5), () {
      if (!state.listUserInRoom
          .contains(int.tryParse(state.tabletIdFirebase))) {
        onEndCall();
      }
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

  changeMic() async{
    await callRepo.changeMic(micOn: !state.micOn);
    emit(state.copyWith(micOn: !state.micOn));
  }

  callKitchen({required int tabletId}) async {
    await adminRepo.callKitchen(tabletId: tabletId);
  }
}
