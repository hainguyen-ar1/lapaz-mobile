import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';

import 'item.leftbar.cubit.state.dart';

class ItemLeftBarCubit extends Cubit<ItemLeftBarCubitState> {
  final ConversationGlobalRepository conversationGlobalRepository =
      ConversationGlobalRepository();
  final int userId;
  final String roomId;
  bool isFirstLoadName = true;
  late StreamSubscription<int> _listSubscriptionCountUnread;
  late StreamSubscription<String> _listSubscriptionName;
  late StreamSubscription<String> _streamSubscriptionLastUserName;

  ItemLeftBarCubit({required this.roomId, required this.userId})
      : super(const ItemLeftBarCubitState(
            name: '', lastMessage: '', countUnread: 0)) {
    initialData();
  }
  initialData() {
    _listSubscriptionCountUnread = conversationGlobalRepository
        .listenNumberUnread(roomId: roomId, userId: userId)
        .listen((event) {
      emit(state.copyWith(countUnread: event));
    });

    _listSubscriptionName = conversationGlobalRepository
        .listenNameUser(roomId: roomId)
        .listen((event) {
      if (isFirstLoadName) {
        isFirstLoadName = false;
        emit(state.copyWith(name: event));
      }
    });
    _streamSubscriptionLastUserName = conversationGlobalRepository
        .listenLastSenderName(roomId: roomId)
        .listen((event) {
      emit(state.copyWith(lastMessage: event));
    });
  }

  @override
  Future<void> close() async {
    _listSubscriptionCountUnread.cancel();
    _listSubscriptionName.cancel();
    _streamSubscriptionLastUserName.cancel();
    super.close();
  }
}
