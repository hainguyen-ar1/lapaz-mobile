import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/admin/get_list_motion.res.dart';
import 'package:lapaz/data/model/call/room_call.res.dart';
import 'package:lapaz/data/model/extra_route/idol_call_extra.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';

part 'call_idol_state.dart';

class CallIdolCubit extends Cubit<CallIdolState> {
  final CallRepo callRepo;
  final IdolCallExtra extra;
  final Function onEndCall;
  final CollectionReference _collectionRoom =
      FirebaseFirestore.instance.collection('calls');
  var firstStartCallTime = true;
  var watingWhenListUserEmpty = true;
  final Function onStartTimer;
  final Function onEndTimer;
  CallIdolCubit(
      {required this.callRepo,
      required this.extra,
      required this.onEndCall,
      required this.onStartTimer,
      required this.onEndTimer})
      : super(
          CallIdolState(
            micOn: true,
            showMotion: false,
            callStatus: CallStatus.connecting,
            agoraToken: '',
            channelName: '',
            listMotion: const [],
            motionSelected: DataListMotion(),
            listUserInRoom: const [],
            listChange: 1,
            tabletIdFirebase: '',
            adminIdFirebase: '',
          ),
        ) {
    callAgora(channelName: extra.channelName, agoraToken: extra.agoraToken);
    callRepo.userLocalUid.listen((event) {
      callRepo.updateUidFirebase(uid: event ?? 0, channel: state.channelName);
    });
    listenRoomFirebase(roomId: extra.channelName).listen((event) {
      emit(state.copyWith(
        tabletIdFirebase: event.agoraUidTablet,
        adminIdFirebase: event.agoraUidAdmin,
      ));
    });

    callRepo.partnerRemoteUid.listen((event) {
      if (firstStartCallTime) {
        onStartTimer();
        firstStartCallTime = false;
      }
      List<int> newList = List.from(state.listUserInRoom);
      newList.add(event ?? 0);
      emit(state.copyWith(
          listUserInRoom: newList, listChange: state.listChange + 1));
      if (state.listUserInRoom.contains(int.tryParse(state.adminIdFirebase))) {
        disableMic();
      }
      print(
          '---listUserInRoom ${state.listUserInRoom} in callRepo.partnerRemoteUid ');

      if ('$event' == state.adminIdFirebase) {
        print('---@ idol end call when admin join ');
      }
    });

    callRepo.userLeave.listen((event) {
      var list = state.listUserInRoom;
      list.remove(event);
      emit(state.copyWith(
          listUserInRoom: list, listChange: state.listChange + 1));
      print('---listUserInRoom ${state.listUserInRoom} in callRepo.userLeave ');
      if ('$event' == state.tabletIdFirebase) {
        endCall(
            onSuccess: () {
              onEndCall();
              firstStartCallTime = true;
              onEndTimer();
            },
            onError: (onError) {});
      }
      if ('$event' == state.adminIdFirebase) {
        enableMic();
      }
    });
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

  @override
  Future<void> close() {
    endCall(onSuccess: () {}, onError: (onError) {});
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
      motionSelected: DataListMotion(),
      listUserInRoom: const [],
      listChange: 1,
      tabletIdFirebase: '',
      adminIdFirebase: '',
    ));
    getMotion();
    callRepo.listenConnecting(
        token: agoraToken,
        channelName: channelName,
        onSuccess: (connect) {
          watingWhenListUserEmpty = false;
          emit(state.copyWith(
              callStatus: connect ? CallStatus.connected : CallStatus.end));
          Future.delayed(const Duration(seconds: 5), () {
            if (!state.listUserInRoom
                .contains(int.tryParse(state.tabletIdFirebase))) {
              onEndCall();
            }
          });
        });
  }

  void endCall(
      {required Function onSuccess, required Function(String) onError}) async {
    callRepo.endCallAgora();
    var res = await callRepo.endCall(channelName: state.channelName);
    res.when(success: (response) {
      onSuccess();
    }, error: (error) {
      onError(error.content ?? '');
    });
    emit(state.copyWith(callStatus: CallStatus.end));
  }

  changeMic() {
    callRepo.changeMic(micOn: !state.micOn);
    emit(state.copyWith(micOn: !state.micOn));
  }

  disableMic() {
    callRepo.changeMic(micOn: false);
    emit(state.copyWith(micOn: false));
  }

  enableMic() {
    callRepo.changeMic(micOn: true);
    emit(state.copyWith(micOn: true));
  }

  showEmotion() {
    emit(state.copyWith(showMotion: !state.showMotion));
  }
}
