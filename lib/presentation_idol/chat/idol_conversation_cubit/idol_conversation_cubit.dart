import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/repositories/idol_chat_repo.dart';

part 'idol_conversation_state.dart';

class IdolConversationCubit extends Cubit<IdolConversationState> {
  final int tabletId;
  final int currentUserId;
  final IdolChatRepo _idolChatRepo = IdolChatRepo();
  final TextEditingController textController = TextEditingController();
  IdolConversationCubit({required this.tabletId, required this.currentUserId})
      : super(const IdolConversationState(
            roomId: 0, conversations: [], sendMess: 1)) {
    initListConversation();
  }

  initListConversation() async {
    var resGetRoom =
        await _idolChatRepo.getRoomWithTablet(tabletId: '$tabletId');
    resGetRoom.when(success: (success) async {
      if (success.getRoomId != 0) {
        var res = await _idolChatRepo.getConversation(
            roomId: '${success.getRoomId}', page: 1);
        res.when(
          success: (response) {
            print('---get conver suces: ${response.data?.length}');
            emit(state.copyWith(
                conversations: response.data, roomId: success.getRoomId));
            if (success.getRoomId != 0) {
              _idolChatRepo.initForNewMess(
                  roomId: '${success.getRoomId}',
                  onNewMess: (newMess) {
                    if (currentUserId != newMess.userId) {
                      _addNewMess(newMess: newMess);
                    }
                  });
            }
          },
          error: (error) {
            print('---error get conversation: $error');
          },
        );
      }
    }, error: (error) {
      print('---error get room id : $error');
    });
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
      var res = await _idolChatRepo.sendTextMessage(
          content: mess, roomId: state.roomId);

      res.when(
        success: (response) {
          print('---send mess success');
          updateStatusSend(idCompare: idCompare, status: SendStatus.sent);
          // _addNewMess(newMess: response.data!);
        },
        error: (error) {
          print('---error: $error');
          updateStatusSend(idCompare: idCompare, status: SendStatus.error);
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
