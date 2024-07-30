import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/firebase_repo.dart';

class ListenBlackgroundCallCubit extends Cubit<String?> {
  final FirebaseRepo firebaseRepo;
  final String callId;
  late StreamSubscription<String?> _listenImageBackgroundCall;
  ListenBlackgroundCallCubit({
    required this.firebaseRepo,
    required this.callId,
  }) : super(null) {
    _listenImageBackgroundCall =
        firebaseRepo.listenImageBackgroundCall(callId).listen((event) {
      emit(event);
    });
  }

  @override
  Future<void> close() {
    _listenImageBackgroundCall.cancel();
    return super.close();
  }
}
