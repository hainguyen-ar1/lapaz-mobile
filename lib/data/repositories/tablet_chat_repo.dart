import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:lapaz/data/model/admin/send_text.res.dart';
import 'package:lapaz/data/model/admin/send_voice.res.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/services/tablet_chat_service.dart';

class TabletChatRepo {
  final TabletChatService _tabletChatService = TabletChatService();
  final CollectionReference<Map<String, dynamic>> _chatCollection =
      FirebaseFirestore.instance.collection('chats');
  late StreamSubscription<ItemConversation> _streamNewMess;
  bool isFirstTime = true;

  initForNewMess(
      {required String roomId, required Function(ItemConversation) onNewMess}) {
    _streamNewMess =
        listtenConversationHaveNewMess(roomId: roomId).listen((event) {
      if (!isFirstTime) {
        onNewMess(event);
      }
      isFirstTime = false;
    });
  }

  close() {
    _streamNewMess.cancel();
  }

  Stream<ItemConversation> listtenConversationHaveNewMess(
      {required String roomId}) {
    return _chatCollection
        .doc(roomId)
        .collection('messages')
        .orderBy("created_at", descending: true)
        .limit(1)
        .withConverter(
          fromFirestore: (snapshot, options) =>
              ItemConversation.fromJson(snapshot.data() ?? {}),
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) => event.docChanges
            .where((element) => element.type == DocumentChangeType.added)
            .map((e) {
              print('---@ new mess: ${e.doc.data()?.content ?? "null"}');
              return e.doc.data() ?? ItemConversation();
            })
            .toList()
            .first);
  }

  Future<WrapResponse<GetConversationRes>> getConversation(
      {required int page}) async {
    return await _tabletChatService.getConversation(page: page);
  }

  Future<WrapResponse<SendTextRes>> sendTextMessage(
      {required String content, required int roomId}) async {
    return await _tabletChatService.sendTextMessage(
        content: content, roomId: roomId);
  }

  Future<WrapResponse<SendVoidRes>> sendVoiceMessage(
      {required File file, required int roomId}) async {
    return await _tabletChatService.sendVoiceMessage(
        file: file, roomId: roomId);
  }

  Future<WrapResponse<SendVoidRes>> sendVoiceMessageUint8(
      {required int roomId,
      required Uint8List recordData,
      required String fileName}) async {
    return await _tabletChatService.sendVoiceMessageUint8(
        recordData: recordData, fileName: fileName, roomId: roomId);
  }

  Future<String> dowloadAudio(
      {required String url, required String filename}) async {
    return await _tabletChatService.dowloadAudio(url: url, filename: filename);
  }

  Future<bool> cleanMessage() async {
    return await _tabletChatService.cleanMessage();
  }

  cleanTable() async {
    await _tabletChatService.cleanTable();
  }
}
