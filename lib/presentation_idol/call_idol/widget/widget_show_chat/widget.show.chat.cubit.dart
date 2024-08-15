import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';

class WidgetShowChatCubit extends Cubit<WidgetShowChatState> {
  final int tabletId;
  final IdolRepo idolRepo;
  final ConversationGlobalRepository conversationGlobalRepository =
      ConversationGlobalRepository();
  late StreamSubscription<ItemConversation> _streamSubscriptionRoomVtuber;
  late StreamSubscription<ItemConversation> _streamSubscriptionRoomOperation;
  final int currenUserId;
  int roomVtuber = 0;
  int roomOperation = 0;

  WidgetShowChatCubit({
    required this.currenUserId,
    required this.tabletId,
    required this.idolRepo,
  }) : super(const WidgetShowChatState(
            hasMessRoomOperation: false, hasMessRoomVtuber: false)) {
    getRoomVtuber();
    getRoomOperation();
  }

  getRoomVtuber() async {
    var res = await idolRepo.getRoom(
        tabletId: '$tabletId', roomType: RoomTypeEnum.chatTalent);
    res.when(
      success: (success) {
        if (success.data != null && success.data!.isNotEmpty) {
          roomVtuber = success.data!.first.id ?? 0;
          print("WidgetShowChatCubit:   roomVtuber: $roomVtuber ");
        }
      },
      error: (error) {
        print('---err getRoomVtuber: $error');
      },
    );
    startStreamVtuber();
  }

  getRoomOperation() async {
    var res = await idolRepo.getRoom(
        tabletId: '$tabletId', roomType: RoomTypeEnum.chatOperation);
    res.when(
      success: (success) {
        if (success.data != null && success.data!.isNotEmpty) {
          roomOperation = success.data!.first.id ?? 0;
          print("WidgetShowChatCubit:   roomOperation: $roomOperation ");
        }
      },
      error: (error) {
        print('---err getRoomVtuber: $error');
      },
    );
    startStreamOperation();
  }

  startStreamVtuber() {
    _streamSubscriptionRoomVtuber = conversationGlobalRepository
        .listtenConversationHaveNewMess(roomId: roomVtuber.toString())
        .listen((event) {
      if (event.userId != currenUserId &&
          event.viewers != null &&
          !event.viewers!.contains(currenUserId)) {
        emit(state.copyWith(hasMessRoomVtuber: true));
      } else {
        emit(state.copyWith(hasMessRoomVtuber: false));
      }

      print(
          "WidgetShowChatCubit:   state.hasMessRoomVtuber: ${state.hasMessRoomVtuber} ");
    });
  }

  startStreamOperation() {
    _streamSubscriptionRoomOperation = conversationGlobalRepository
        .listtenConversationHaveNewMess(roomId: roomOperation.toString())
        .listen((event) {
      if (event.userId != currenUserId &&
          event.viewers != null &&
          !event.viewers!.contains(currenUserId)) {
        emit(state.copyWith(hasMessRoomOperation: true));
      } else {
        emit(state.copyWith(hasMessRoomOperation: false));
      }
      print(
          "WidgetShowChatCubit:   state.hasMessRoomOperation: ${state.hasMessRoomOperation} ");
    });
  }

  @override
  Future<void> close() async {
    _streamSubscriptionRoomVtuber.cancel();
    _streamSubscriptionRoomOperation.cancel();
    super.close();
  }
}

class WidgetShowChatState extends Equatable {
  final bool hasMessRoomVtuber;
  final bool hasMessRoomOperation;
  const WidgetShowChatState(
      {required this.hasMessRoomOperation, required this.hasMessRoomVtuber});

  @override
  List<Object> get props => [hasMessRoomVtuber, hasMessRoomOperation];

  WidgetShowChatState copyWith({
    bool? hasMessRoomVtuber,
    bool? hasMessRoomOperation,
  }) {
    return WidgetShowChatState(
      hasMessRoomVtuber: hasMessRoomVtuber ?? this.hasMessRoomVtuber,
      hasMessRoomOperation: hasMessRoomOperation ?? this.hasMessRoomOperation,
    );
  }
}
