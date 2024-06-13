import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/base/simp_response.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/chat/get_room_idol.res.dart';
import 'package:lapaz/data/services/idol_chat_service.dart';

class IdolChatRepo {
  final IdolChatService _idolChatService = IdolChatService();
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

  Future<WrapResponse<GetRoomWithTablet>> getRoomWithTablet(
      {required String tabletId}) async {
    return await _idolChatService.getRoomWithTablet(tabletId: tabletId);
  }

  Future<WrapResponse<GetConversationRes>> getConversation(
      {required String roomId, required int page}) async {
    return await _idolChatService.getConversation(roomId: roomId, page: page);
  }

  Future<WrapResponse<SimpResponse>> sendTextMessage(
      {required String content, required int roomId}) async {
    return await _idolChatService.sendTextMessage(
        content: content, roomId: roomId);
  }
}
