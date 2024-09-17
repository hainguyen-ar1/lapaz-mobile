import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/voice_message_cubit/voice_message_cubit.dart';

part 'conversation_order_state.dart';

class ConversationOrderCubit extends Cubit<ConversationOrderState> {
  final int tabletId;
  final int currentUserId;
  final Map<int, VoiceMessageCubit> listCubit = {};
  final ConversationGlobalRepository _conversationGlobalRepository =
      ConversationGlobalRepository();
  final TextEditingController textController = TextEditingController();
  var initedListenConversation = false;
  ConversationOrderCubit({
    required this.tabletId,
    required this.currentUserId,
  }) : super(const ConversationOrderState(
            conversations: [], sendMess: 1, roomId: 0)) {
    emitRoomOrder(id: state.roomId);
  }
  emitRoomOrder({required int id}) {
    emit(state.copyWith(roomId: id));
    initListConversation();
  }

  initListConversation() async {
    var res = await _conversationGlobalRepository.getConversation(
        roomId: '${state.roomId}', page: 1);
    res.when(
      success: (response) {
        print('---get conver suces: ${response.data?.length}');
        emit(state.copyWith(conversations: response.data));
        if (state.roomId != 0 && !initedListenConversation) {
          initedListenConversation = true;
          _conversationGlobalRepository.initForNewMess(
              roomId: '${state.roomId}',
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

  _addNewMess({required ItemConversation newMess}) {
    // var list = <ItemConversation>[];
    // list.add(newMess);
    // list.addAll(state.conversations);
    emit(state.copyWith(
        conversations: List.from([newMess, ...state.conversations])));
  }

  sendMessage() async {
    if (textController.text.isNotEmpty) {
      var mess = textController.text;
      if (mess.endsWith('\n')) {
        mess = mess.substring(0, mess.length - 1);
      }
      if (mess.trim().isNotEmpty) {
        var idCompare = genUid(length: 5);
        var itemMessLocal = ItemConversation(
            id: 0,
            userId: currentUserId,
            content: mess,
            messageType: MessageType.text,
            idCompare: idCompare,
            sendStatus: SendStatus.sending,
            read: false,
            userSendType: buildType);

        _addNewMess(newMess: itemMessLocal);

        textController.clear();
        var res = await _conversationGlobalRepository.sendTextMessage(
            content: mess, roomId: state.roomId);

        res.when(
          success: (response) {
            updateStatusSend(
              idCompare: idCompare,
              status: SendStatus.sent,
              sendAt: res.response.data?.createdAt ?? '',
              read: res.response.data?.read ?? false,
              id: res.response.data?.id ?? 0,
            );
          },
          error: (error) {
            print('---error: $error');
            updateStatusSend(
                idCompare: idCompare,
                status: SendStatus.error,
                sendAt: '',
                read: false,
                id: res.response.data?.id ?? 0);
          },
        );
      }
    }
  }

  sendMessageTemplate(String content) async {
    if (content.isEmpty) {
      return;
    }
    var idCompare = genUid(length: 5);
    var itemMessLocal = ItemConversation(
        id: 0,
        userId: currentUserId,
        content: content,
        messageType: MessageType.text,
        idCompare: idCompare,
        sendStatus: SendStatus.sending,
        read: false,
        userSendType: buildType);

    _addNewMess(newMess: itemMessLocal);

    textController.clear();
    var res = await _conversationGlobalRepository.sendTextMessage(
        content: content, roomId: state.roomId);

    res.when(
      success: (response) {
        updateStatusSend(
          idCompare: idCompare,
          status: SendStatus.sent,
          sendAt: res.response.data?.createdAt ?? '',
          read: res.response.data?.read ?? false,
          id: res.response.data?.id ?? 0,
        );
      },
      error: (error) {
        print('---error: $error');
        updateStatusSend(
            idCompare: idCompare,
            status: SendStatus.error,
            sendAt: '',
            read: false,
            id: res.response.data?.id ?? 0);
      },
    );
  }

  updateStatusSend(
      {required String idCompare,
      required SendStatus status,
      required bool read,
      required int id,
      required String sendAt}) {
    var index = state.conversations
        .indexWhere((element) => element.idCompare == idCompare);
    var listComplete = state.conversations;
    listComplete[index] = listComplete[index]
        .copyWith(sendStatus: status, createdAt: sendAt, read: read, id: id);

    emit(state.copyWith(
        conversations: listComplete, sendMess: state.sendMess + 1));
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
        print('---error: $error');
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
