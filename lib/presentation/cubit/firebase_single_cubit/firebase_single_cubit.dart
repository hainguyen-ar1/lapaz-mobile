import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';
import 'package:rxdart/rxdart.dart';

part 'firebase_single_state.dart';

class FirebaseSingleCubit extends Cubit<FirebaseSingleState> {
  final FirebaseRepo firebaseRepo;
  final AuthenticationRepository authenRepo;
  late StreamSubscription<int?> _idolCallSession;
  FirebaseSingleCubit({required this.firebaseRepo, required this.authenRepo})
      : super(
          const FirebaseSingleState(idolCallSession: 0),
        ) {
    initFirebaseSingle();
    idolCallSession.add(0);
  }

  int _changeCount = 0;
  final idolCallSession = BehaviorSubject<int>();
  ValueStream<int> get idolCallSessionStream => idolCallSession.stream;

  initFirebaseSingle() async {
    var res = await authenRepo.getUserData();
    print('---inttt ${res.callRoomTablet?.id ?? 0}');
    _idolCallSession = firebaseRepo
        .listenIdolCall(roomId: (res.callRoomTablet?.id ?? 0).toString())
        .listen((event) {
      _changeCount++;

      if (_changeCount > 1 &&
          event != null &&
          event > 0 &&
          event != state.idolCallSession) {
        print('---on change idol_status: $event');
        idolCallSession.add(event);
        autoJoinCall();
      }
      emit(state.copyWith(idolCallSession: event ?? 0));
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
