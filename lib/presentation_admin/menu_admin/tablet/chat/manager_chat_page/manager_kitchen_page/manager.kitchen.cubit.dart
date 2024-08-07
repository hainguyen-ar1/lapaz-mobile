import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';

import 'manager.kitchen.cubit.state.dart';

class ManagerKitchenCubit extends Cubit<ManagerKitchenCubitState> {
  final AuthenticationRepository authenticationRepository;
  final ConversationGlobalRepository conversationGlobalRepository =
      ConversationGlobalRepository();
  late StreamSubscription<int> _listenNumberUnread;
  late StreamSubscription<String> _listenNameUser;
  bool isFirst = true;

  final int roomId;
  ManagerKitchenCubit(
      {required this.roomId, required this.authenticationRepository})
      : super(const ManagerKitchenCubitState(countUnread: 0, nameUser: '')) {
    startStream();
  }
  startStream() {
    _listenNumberUnread = conversationGlobalRepository
        .listenNumberUnread(
            roomId: roomId.toString(),
            userId: authenticationRepository.currentUser?.id ?? -1)
        .listen((int unread) {
      emit(state.copyWith(countUnread: unread));
    });

    _listenNameUser = conversationGlobalRepository
        .listenNameUser(
          roomId: roomId.toString(),
        )
        .listen((event) {
          if (isFirst) {
             emit(state.copyWith(nameUser: event));
            isFirst = false;
            return;
          }
         
        });
  }

  @override
  Future<void> close() {
    _listenNumberUnread.cancel();
    _listenNameUser.cancel();
    return super.close();
  }
}
