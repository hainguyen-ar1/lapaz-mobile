import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/data/model/call/room_call.res.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';
import 'package:lapaz/presentation/cubit/firebase_single_cubit/status_room_call.enum.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:rxdart/rxdart.dart';

part 'customer_call_state.dart';

class CustomerCallCubit extends Cubit<CustomerCallState> {
  final CallRepo callRepo;
  final CollectionReference _collectionRoom =
      FirebaseFirestore.instance.collection('calls');
  InAppWebViewController? controller;
  var firstLoadIdol = true;
  var firstStartCallTime = true;
  var watingWhenListUserEmpty = true;
  Timer? timer;
  final Function onStartTimer;
  final Function onEndTimer;
  final Function onEndCall;
  final ValueStream<StatusIdolType> idolCallSessionStream;
  final ValueStream<String> statusCallSession;
  int firstCreate = 0;
  final BuildContext contextJoinCall;
  final int roomId;

  CustomerCallCubit({
    required this.callRepo,
    required this.onStartTimer,
    required this.onEndCall,
    required this.onEndTimer,
    required this.idolCallSessionStream,
    required this.statusCallSession,
    required this.contextJoinCall,
    required this.roomId,
  }) : super(const CustomerCallState(
            micOn: true,
            cameraOn: true,
            callStatus: CallStatus.connecting,
            agoraToken: '',
            channelName: '',
            userShowVrm: UserShowVrm.admin,
            currentVrm: '',
            currentVrma: '',
            listChange: 1,
            showInteruptCounting: false,
            timeInteruptCounting: 5,
            talentIdFirebase: '',
            adminIdFirebase: '',
            wasOnTheCall: false,
            listUserInRoom: [],
            idolCallSession: 0)) {
    idolCallSessionStream.listen((event) {
      if (event.statusIdol != state.idolCallSession && firstCreate > 0) {
        contextJoinCall.showLoadingDialog(
          callback: (callback) async {
            // await context
            //     .read<ListenStatusUserFirebaseCubit>()
            //     .callHadGuest();
            await customerJoinCall(
              onError: (errMessage) {
                print('----show dialog err on homepage');
                callback.pop();
              },
              onSuccess: (channel) {
                callback.pop();
                print('--- start call succes : channel - $channel');
                contextJoinCall
                    .read<NavbarCubit>()
                    .changePageView(type: PageViewType.call, fromIdol: true);
                // context.read<TimeCallCubit>().startTimer();
              },
              roomId: roomId.toString(),
            );
          },
        );
      }
      firstCreate++;
    });
    statusCallSession.listen((event) {
      if (event == StatusRoomCall.endCall.name) {
        endCall(
            onError: (onError) {},
            onSucess: () {
              firstStartCallTime = true;
              onEndTimer();
              emit(state.copyWith(wasOnTheCall: true));
            });
        onEndCall();
      }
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
      print('---new listUserInRoom: ${state.listUserInRoom}');
      if (state.listUserInRoom.length >= 2) {
        // '$event' == state.adminIdFirebase) { //adminIdFirebase update sau event - can dong bo
        print('---show interupt coutting');
        emit(state.copyWith(showInteruptCounting: true));
      }
    });
    callRepo.userLeave.listen((event) {
      print('---callRepo.userLeave.listen: $event');
      var list = state.listUserInRoom;
      list.remove(event);
      if (list.isEmpty) {
        emit(state.copyWith(wasOnTheCall: true));
      }
      emit(state.copyWith(
          listUserInRoom: list, listChange: state.listChange + 1));
      print('---list after remove: ${state.listUserInRoom}');
      if (state.listUserInRoom.isEmpty && !watingWhenListUserEmpty) {
        // print('---end call when list user empty');
        endCall(
            onError: (onError) {},
            onSucess: () {
              // ignore: deprecated_member_use
              controller?.clearCache();
              firstStartCallTime = true;
              onEndTimer();
              emit(state.copyWith(wasOnTheCall: true));
            });
        onEndCall();
      }
    });

    callRepo.userLocalUid.listen((event) {
      print('---callRepo.userLocalUid.listen: $event');
      callRepo.updateUidFirebase(uid: event ?? 0, channel: state.channelName);
    });
  }
  changeVrm({required RoomCallFirebase roomCallFirebase}) async {
    var userShowVrm = roomCallFirebase.userShowVrm ?? UserShowVrm.talent;
    var vrmIdol = roomCallFirebase.idol ?? '';
    var vrmAdmin = roomCallFirebase.idolAdmin ?? '';
    var motionIdol = roomCallFirebase.motion ?? '';
    var motionAdmin = roomCallFirebase.motionAdmin ?? '';
    //first load idol
    if (firstLoadIdol) {
      changeIdol(
          fileName: userShowVrm == UserShowVrm.talent ? vrmIdol : vrmAdmin);
      await Future.delayed(const Duration(milliseconds: 2000));
      changeMotion(
          motionName:
              userShowVrm == UserShowVrm.talent ? motionIdol : motionAdmin);
      emit(state.copyWith(
          userShowVrm: userShowVrm == UserShowVrm.talent
              ? UserShowVrm.talent
              : UserShowVrm.admin,
          currentVrm: userShowVrm == UserShowVrm.talent ? vrmIdol : vrmAdmin,
          currentVrma:
              userShowVrm == UserShowVrm.talent ? motionIdol : motionAdmin));
      firstLoadIdol = false;
    }

    //check user show vrm
    if (state.userShowVrm != userShowVrm) {
      changeIdol(
          fileName: userShowVrm == UserShowVrm.talent ? vrmIdol : vrmAdmin);
      await Future.delayed(const Duration(milliseconds: 3000));
      changeMotion(
          motionName:
              userShowVrm == UserShowVrm.talent ? motionIdol : motionAdmin);
    } else {
      //check idol
      if (state.currentVrm !=
          (userShowVrm == UserShowVrm.talent ? vrmIdol : vrmAdmin)) {
        changeIdol(
            fileName: userShowVrm == UserShowVrm.talent ? vrmIdol : vrmAdmin);
      }

      //check motion
      if (state.currentVrma !=
          (userShowVrm == UserShowVrm.talent ? motionIdol : motionAdmin)) {
        changeMotion(
            motionName:
                userShowVrm == UserShowVrm.talent ? motionIdol : motionAdmin);
      }
    }

    emit(state.copyWith(
        userShowVrm: userShowVrm,
        currentVrm: userShowVrm == UserShowVrm.talent ? vrmIdol : vrmAdmin,
        currentVrma:
            userShowVrm == UserShowVrm.talent ? motionIdol : motionAdmin));
  }

  @override
  Future<void> close() {
    print('---close cubit');
    timer?.cancel();
    callRepo.endCall(channelName: state.channelName);
    callRepo.endCallAgora();
    return super.close();
  }

  changeIdol({required String fileName}) {
    print('---change idol : $fileName');
    controller?.evaluateJavascript(source: """
                                  window.dispatchEvent(new CustomEvent("changeVrm", {detail: ${jsonEncode({
          'idolName': '$fileName',
        })}}));
                              """);
  }

  changeMotion({required String motionName}) {
    print('---change motion : $motionName ');
    controller?.evaluateJavascript(source: """
        window.dispatchEvent(new CustomEvent("changeBvh", {detail: ${jsonEncode({
          'idolBvh': '$motionName',
        })}}));
    """);
  }

  void changeRig({required Map<String, dynamic> rigData}) {
    final jsonData = jsonEncode(rigData);
    print('---change rig : $jsonData');
    controller?.evaluateJavascript(source: """
    window.dispatchEvent(new CustomEvent("changeRig", { detail: $jsonData }));
  """);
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

  customerJoinCall(
      {required Function(String) onError,
      required Function(String) onSuccess,
      required String roomId}) async {
    var res = await callRepo.tabletJoinCall(roomId: roomId);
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
    emit(
      CustomerCallState(
        micOn: true,
        cameraOn: true,
        callStatus: CallStatus.connecting,
        agoraToken: agoraToken,
        channelName: channelName,
        userShowVrm: UserShowVrm.admin,
        currentVrm: '',
        currentVrma: '',
        listChange: 1,
        showInteruptCounting: false,
        timeInteruptCounting: 5,
        talentIdFirebase: '',
        adminIdFirebase: '',
        wasOnTheCall: false,
        listUserInRoom: const [],
        idolCallSession: 0,
      ),
    );
    callRepo.listenConnecting(
        token: agoraToken,
        channelName: channelName,
        onSuccess: (connect) {
          watingWhenListUserEmpty = false;
          emit(state.copyWith(
              callStatus: connect ? CallStatus.connected : CallStatus.end));
        });
  }

  void endCall(
      {required Function(String) onError, required Function onSucess}) async {
    callRepo.endCallAgora();
    var res = await callRepo.endCall(channelName: state.channelName);
    res.when(success: (response) {
      debugPrint('---call api end call success');
      onSucess();
    }, error: (error) {
      onError(error.content ?? '');
    });
    controller?.clearCache;
    emit(state.copyWith(
        callStatus: CallStatus.end,
        listUserInRoom: [],
        wasOnTheCall: true,
        listChange: state.listChange + 1));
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

  void startInteruptCounting() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.timeInteruptCounting > 1) {
        emit(state.copyWith(
            timeInteruptCounting: state.timeInteruptCounting - 1));
      } else {
        timer.cancel();
        emit(state.copyWith(
            showInteruptCounting: false, timeInteruptCounting: 5));
      }
    });
  }

  emitUidTalentAndAdminFromFirebaseChange(
      {required String uidTalent, required String uidAdmin}) {
    emit(
        state.copyWith(talentIdFirebase: uidTalent, adminIdFirebase: uidAdmin));
  }
}
