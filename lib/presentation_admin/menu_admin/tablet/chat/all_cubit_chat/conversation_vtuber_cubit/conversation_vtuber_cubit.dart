import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/voice_message_cubit/voice_message_cubit.dart';

part 'conversation_vtuber_state.dart';

class ConversationVtuberCubit extends Cubit<ConversationVtuberState> {
  final int tabletId;
  final int currentUserId;
  final int roomVtuber;
  final Map<int, VoiceMessageCubit> listCubit = {};
  final ConversationGlobalRepository _conversationGlobalRepository =
      ConversationGlobalRepository();
  final TextEditingController textController = TextEditingController();
  ConversationVtuberCubit(
      {required this.tabletId,
      required this.currentUserId,
      required this.roomVtuber})
      : super(ConversationVtuberState(
            conversations: const [], sendMess: 1, roomId: roomVtuber)) {
    print('---create vtuber cubit $roomVtuber');
    initListConversation();
  }

  initListConversation() async {
    var res = await _conversationGlobalRepository.getConversation(
        roomId: '$roomVtuber', page: 1);
    res.when(
      success: (response) {
        print('---get conver suces: ${response.data?.length}');
        emit(state.copyWith(conversations: response.data, roomId: roomVtuber));
        if (roomVtuber != 0) {
          _conversationGlobalRepository.initForNewMess(
              roomId: '$roomVtuber',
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
      var res = await _conversationGlobalRepository.sendTextMessage(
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

  sendVoiceMessage(
      {required Uint8List recordData, required String fileName}) async {
    var idCompare = genUid(length: 5);
    // var itemMessLocal = ItemConversation(
    //     id: 0,
    //     userId: currentUserId,
    //     content: fileName,
    //     messageType: MessageType.voice,
    //     documentsVoice: [
    //       // "https://lapaz-bucket.s3.us-east-2.amazonaws.com/lapaz_nEX9E_1719218043236.m4a"
    //     ],
    //     idCompare: idCompare,
    //     sendStatus: SendStatus.sending,
    //     isLocalMessage: true,
    //     userSendType: buildType);

    // _addNewMess(newMess: itemMessLocal);

    var res = await _conversationGlobalRepository.sendVoiceMessage(
        recordData: recordData, fileName: fileName, roomId: state.roomId);

    res.when(
      success: (response) {
        print('---send voice success');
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

        // updateStatusSend(idCompare: idCompare, status: SendStatus.sent);
        // _addNewMess(newMess: response.data!);
      },
      error: (error) {
        print('---error: $error');
        var itemMessLocal = ItemConversation(
            id: 0,
            userId: currentUserId,
            content: '',
            messageType: MessageType.voice,
            documentsVoice: [
              // "https://lapaz-bucket.s3.us-east-2.amazonaws.com/lapaz_nEX9E_1719218043236.m4a"
            ],
            idCompare: genUid(length: 5),
            sendStatus: SendStatus.error,
            isLocalMessage: true,
            userSendType: buildType);
        _addNewMess(newMess: itemMessLocal);
        // updateStatusSend(idCompare: '', status: SendStatus.error);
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
