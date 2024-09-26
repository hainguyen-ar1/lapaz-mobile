import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/repositories/tablet_chat_repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/voice_message_cubit/voice_message_cubit.dart';
part 'tablet_conversation_state.dart';

class TabletConversationCubit extends Cubit<TabletConversationState> {
  final ScrollController controller = ScrollController();
  final TabletChatRepo tabletChatRepo;
  final Map<int, VoiceMessageCubit> listCubit = {};
  final TextEditingController textController = TextEditingController();
  final int currentUserId;
  TabletConversationCubit(
      {required this.currentUserId, required this.tabletChatRepo})
      : super(const TabletConversationState(
            roomId: 0, conversations: [], sendMess: 1)) {
    initListConversation();
  }

  initListConversation() async {
    var res = await tabletChatRepo.getConversation(page: 1);
    res.when(
      success: (response) {
        print('---get conver suces: ${response.data?.length}');
        emit(state.copyWith(
            conversations: response.data, roomId: response.chatRoom?.id ?? 0));
        if (response.chatRoom?.id != null) {
          tabletChatRepo.initForNewMess(
              roomId: '${response.chatRoom?.id!}',
              onNewMess: (newMess) {
                if ((newMess.userId != currentUserId && newMess.id != 0) ||
                    (newMess.id != 0 &&
                        newMess.messageType == MessageType.voice)) {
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
    print('---add new path : ${newMess.documentsVoice.toString()}');
    list.addAll(state.conversations);

    emit(state.copyWith(conversations: list));
    if (newMess.userId == currentUserId) {
      controller.animateTo(0,
          duration: const Duration(milliseconds: 500), curve: Curves.ease);
    }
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
            userSendType: buildType);

        _addNewMess(newMess: itemMessLocal);
        textController.clear();
        var res = await tabletChatRepo.sendTextMessage(
            content: mess, roomId: state.roomId);
        res.when(
          success: (response) {
            print('---send mess success');
            updateStatusSend(
              idCompare: idCompare,
              status: SendStatus.sent,
              sendAt: res.response.data?.createdAt ?? '',
              id: res.response.data?.id ?? 0,
              read: res.response.data?.read ?? false,
            );
            // _addNewMess(newMess: response.data!);
          },
          error: (error) {
            updateStatusSend(
                idCompare: idCompare,
                status: SendStatus.error,
                read: false,
                sendAt: '',
                id: 0);
            print('---error: $error');
          },
        );
      }
    }
  }

  sendVoice({required String path}) async {
    File file = File(path);
    // var idCompare = genUid(length: 5);
    // var itemMessLocal = ItemConversation(
    //     id: genIntId(length: 5),
    //     userId: currentUserId,
    //     content: '',
    //     messageType: MessageType.voice,
    //     documentsVoice: [path],
    //     idCompare: idCompare,
    //     sendStatus: SendStatus.sending,
    //     isLocalMessage: true,
    //     userSendType: buildType);

    // _addNewMess(newMess: itemMessLocal);
    // var res =
    await tabletChatRepo.sendVoiceMessage(file: file, roomId: state.roomId);
    // res.when(
    //   success: (response) {
    //     print('---send voice success');
    //     updateStatusSend(
    //       idCompare: idCompare,
    //       status: SendStatus.sent,
    //       sendAt: res.response.data?.createdAt ?? '',
    //       id: res.response.data?.id ?? 0,
    //       read: res.response.data?.read ?? false,
    //     );
    //     // _addNewMess(newMess: response.data!);
    //   },
    //   error: (error) {
    //     updateStatusSend(
    //       idCompare: idCompare,
    //       status: SendStatus.error,
    //       sendAt: res.response.data?.createdAt ?? '',
    //       id: res.response.data?.id ?? 0,
    //       read: res.response.data?.read ?? false,
    //     );
    //     print('---error voice: $error');
    //   },
    // );
  }

  sendVoiceMessage(
      {required Uint8List recordData, required String fileName}) async {
    // var res =
    await tabletChatRepo.sendVoiceMessageUint8(
        recordData: recordData, fileName: fileName, roomId: state.roomId);

    // res.when(
    //   success: (response) {
    //     var itemMessLocal = ItemConversation(
    //         id: response.data!.id,
    //         userId: response.data!.userId,
    //         content: response.data!.content,
    //         messageType: MessageType.voice,
    //         createdAt: response.data!.createdAt,
    //         documentsVoice: response.data!.documentsVoice,
    //         sendStatus: SendStatus.sent,
    //         isLocalMessage: true,
    //         userSendType: buildType);
    //     _addNewMess(newMess: itemMessLocal);
    //   },
    //   error: (error) {
    //     print('---error: $error');
    //     var itemMessLocal = ItemConversation(
    //         id: 0,
    //         userId: currentUserId,
    //         content: '',
    //         messageType: MessageType.voice,
    //         documentsVoice: [],
    //         idCompare: genUid(length: 5),
    //         sendStatus: SendStatus.error,
    //         isLocalMessage: true,
    //         userSendType: buildType);
    //     _addNewMess(newMess: itemMessLocal);
    //   },
    // );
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

  // MessageVoiceCubit getMessageVoiceCubit(int id) {
  //   if (listCubit[id] == null) {
  //     listCubit[id] = MessageVoiceCubit(
  //         tabletChatRepo: tabletChatRepo,
  //         item: state.conversations.firstWhere((element) => element.id == id));
  //   }
  //   return listCubit[id]!;
  // }
  VoiceMessageCubit getMessageVoiceCubit(int id) {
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

  cleanMessage() async {
    var check = await tabletChatRepo.cleanMessage();
    if (check) {
      emit(state.copyWith(conversations: []));
    }
  }

  cleanMessageLocal() {
    emit(state.copyWith(conversations: []));
  }

  @override
  Future<void> close() {
    listCubit.forEach((key, value) {
      value.closeControler();
    });
    return super.close();
  }
}
