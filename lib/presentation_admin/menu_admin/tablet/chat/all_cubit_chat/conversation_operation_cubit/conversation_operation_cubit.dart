import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/voice_message_cubit/voice_message_cubit.dart';

part 'conversation_operation_state.dart';

class ConversationOperationCubit extends Cubit<ConversationOperationState> {
  final int tabletId;
  final int currentUserId;
  final Map<int, VoiceMessageCubit> listCubit = {};
  final ConversationGlobalRepository _conversationGlobalRepository =
      ConversationGlobalRepository();
  var initedListenConversation = false;
  ConversationOperationCubit({
    required this.tabletId,
    required this.currentUserId,
  }) : super(const ConversationOperationState(
          roomId: 0,
          conversations: [],
          conversationChange: 0,
          sendMess: 1,
        )) {
    print('---on create ConversationOperationCubit $tabletId');
  }

  emitRoomOperation({required int id}) {
    emit(state.copyWith(roomId: id));
    initListConversation();
  }

  initListConversation() async {
    var res = await _conversationGlobalRepository.getConversation(
        roomId: '${state.roomId}', page: 1);
    res.when(
      success: (response) {
        print('---get conver suces: ${response.data?.length}');
        emit(
            state.copyWith(conversations: response.data, roomId: state.roomId));
        if (state.roomId != 0 && !initedListenConversation) {
          initedListenConversation = true;
          _conversationGlobalRepository.initForNewMess(
              roomId: '${state.roomId}',
              onNewMess: (newMess) {
                if (currentUserId != newMess.userId && (currentUserId != 0)) {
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

  _addNewMess({required ItemConversation newMess}) {
    emit(state.copyWith(
        conversations: List.from([newMess, ...state.conversations]),
        conversationChange: state.conversationChange + 1));
  }

  updateStatusSend(
      {required String idCompare,
      required SendStatus status,
      required String sendAt}) {
    var index = state.conversations
        .indexWhere((element) => element.idCompare == idCompare);
    var listComplete = state.conversations;
    listComplete[index] =
        listComplete[index].copyWith(sendStatus: status, createdAt: sendAt);

    emit(state.copyWith(
        conversations: listComplete,
        sendMess: state.sendMess + 1,
        conversationChange: state.conversationChange + 1));
  }

  sendVoiceMessage(
      {required Uint8List recordData, required String fileName}) async {
    var res = await _conversationGlobalRepository.sendVoiceMessage(
        recordData: recordData, fileName: fileName, roomId: state.roomId);

    res.when(
      success: (response) {
        var itemMessLocal = ItemConversation(
            id: response.data!.id,
            userId: response.data!.userId,
            content: response.data!.content,
            messageType: MessageType.voice,
            createdAt: response.data!.createdAt,
            documentsVoice: response.data!.documentsVoice,
            sendStatus: SendStatus.sent,
            isLocalMessage: true,
            userSendType: buildType);
        _addNewMess(newMess: itemMessLocal);
      },
      error: (error) {
        print('---error: ${error.content}');
        var itemMessLocal = ItemConversation(
            id: 0,
            userId: currentUserId,
            content: '',
            messageType: MessageType.voice,
            documentsVoice: [],
            idCompare: genUid(length: 5),
            sendStatus: SendStatus.error,
            isLocalMessage: true,
            userSendType: buildType);
        _addNewMess(newMess: itemMessLocal);
      },
    );
  }

  VoiceMessageCubit getVoiceMessageCubit(int id) {
    if (listCubit[id] == null) {
      var item = state.conversations.firstWhere(
        (element) => element.id == id,
        orElse: () => ItemConversation(),
      );
      listCubit[id] = VoiceMessageCubit(
          uriVoice:
              (item.documentsVoice != null && item.documentsVoice!.isNotEmpty)
                  ? item.documentsVoice!.first
                  : '',
          item: item);
    }
    return listCubit[id]!;
  }

  @override
  Future<void> close() {
    listCubit.forEach((key, value) {
      value.closeControler();
    });
    return super.close();
  }
}
