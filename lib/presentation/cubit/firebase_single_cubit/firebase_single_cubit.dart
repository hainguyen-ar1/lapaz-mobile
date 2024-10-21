import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';
// import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/cubit/firebase_single_cubit/status_room_call.enum.dart';
import 'package:rxdart/rxdart.dart';

part 'firebase_single_state.dart';

class FirebaseSingleCubit extends Cubit<FirebaseSingleState> {
  final FirebaseRepo firebaseRepo;
  final AuthenticationRepository authenRepo;
  late StreamSubscription<StatusIdolType?> _idolCallSession;
  late StreamSubscription<String?> callStatus;
  FirebaseSingleCubit({required this.firebaseRepo, required this.authenRepo})
      : super(
          const FirebaseSingleState(idolCallSession: 0),
        ) {
    initFirebaseSingle();
    // initFirebaseStatus();
    idolCallSession.add(StatusIdolType(statusIdol: 0, isCache: false));
    statusCallSession.add(StatusRoomCall.startCall.name);
  }

  int _changeCount = 0;
  bool _hasCache = false;
  final idolCallSession = BehaviorSubject<StatusIdolType>();
  final statusCallSession = BehaviorSubject<String>();
  ValueStream<StatusIdolType> get idolCallSessionStream =>
      idolCallSession.stream;
  ValueStream<String> get statusCallSessionStream => statusCallSession.stream;

  initFirebaseSingle() async {
    print('---idol status change: INIT');
    var res = await authenRepo.getUserData();
    callStatus = firebaseRepo
        .listenIdolCallStatus(roomId: (res.callRoomTablet?.id ?? 0).toString())
        .listen((event) {
      print('---on change call status: $event');
      if (!privateMode) {
        statusCallSession.add(event ?? StatusRoomCall.startCall.name);
      }

      // emit(state.copyWith(idolCallStatus: event ?? ''));
    });
    print('---inttt ${res.callRoomTablet?.id ?? 0}');
    _idolCallSession = firebaseRepo
        .listenIdolCall(roomId: (res.callRoomTablet?.id ?? 0).toString())
        .listen((event) {
      if (event?.isCache == false) {
        _changeCount++;
        print('---idol status change: ${event?.statusIdol}');
        if (_changeCount > 1 &&
            event?.statusIdol != null &&
            (event?.statusIdol ?? 0) > 0 &&
            event?.statusIdol != state.idolCallSession) {
          print('---on change idol_status: ${event?.statusIdol}');
          if (event?.isCache == false) {
            if (!privateMode) {
              idolCallSession
                  .add(event ?? StatusIdolType(statusIdol: 0, isCache: false));
            }

            print(
                '---on change idol_status add : ${event?.statusIdol} changeCount:  $_changeCount');
          } else {}

          autoJoinCall();
        }
        emit(state.copyWith(idolCallSession: event?.statusIdol ?? 0));
      }
    });
  }

  void autoJoinCall() {
    print('---auto join call');
  }

  @override
  Future<void> close() {
    _idolCallSession.cancel();
    return super.close();
  }
}
