import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/repositories/tablet_chat_repo.dart';

part 'tablet_conversation_state.dart';

class TabletConversationCubit extends Cubit<TabletConversationState> {
  final TabletChatRepo _tabletChatRepo = TabletChatRepo();
  final TextEditingController textController = TextEditingController();
  final int currentUserId;
  TabletConversationCubit({required this.currentUserId})
      : super(const TabletConversationState(
            roomId: 0, conversations: [], sendMess: 1)) {
    initListConversation();
  }

  initListConversation() async {
    var res = await _tabletChatRepo.getConversation(page: 1);
    res.when(
      success: (response) {
        print('---get conver suces: ${response.data?.length}');
        emit(state.copyWith(
            conversations: response.data, roomId: response.chatRoom?.id ?? 0));
        if (response.chatRoom?.id != null) {
          _tabletChatRepo.initForNewMess(
              roomId: '${response.chatRoom?.id!}',
              onNewMess: (newMess) {
                if (newMess.userId != currentUserId) {
                  _addNewMess(newMess: newMess);
                }
              });
        }
      },
      error: (error) {
        print('---error: $error');
      },
    );
  }

  _addNewMess({required ItemConversation newMess}) {
    var list = <ItemConversation>[];
    list.add(newMess);
    list.addAll(state.conversations);

    emit(state.copyWith(conversations: list));
  }

  sendMessage() async {
    if (textController.text.isNotEmpty) {
      var mess = textController.text;
      var idCompare = genUid(length: 5);
      var itemMessLocal = ItemConversation(
          id: 0,
          userId: currentUserId,
          content: mess,
          messageType: MessageType.text,
          idCompare: idCompare,
          sendStatus: SendStatus.sending,
          userSendType: buildType);

      _addNewMess(newMess: itemMessLocal);
      textController.clear();
      var res = await _tabletChatRepo.sendTextMessage(
          content: mess, roomId: state.roomId);
      res.when(
        success: (response) {
          print('---send mess success');
          updateStatusSend(idCompare: idCompare, status: SendStatus.sent);
          // _addNewMess(newMess: response.data!);
        },
        error: (error) {
          updateStatusSend(idCompare: idCompare, status: SendStatus.error);
          print('---error: $error');
        },
      );
    }
  }

  updateStatusSend({required String idCompare, required SendStatus status}) {
    var index = state.conversations
        .indexWhere((element) => element.idCompare == idCompare);
    var listComplete = state.conversations;
    listComplete[index] = listComplete[index].copyWith(sendStatus: status);

    emit(state.copyWith(
        conversations: listComplete, sendMess: state.sendMess + 1));
  }
}
