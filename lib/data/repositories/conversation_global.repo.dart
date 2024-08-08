import 'dart:async';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/admin/send_text.res.dart';
import 'package:lapaz/data/model/admin/send_voice.res.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/chat/joiner.model.dart';
import 'package:lapaz/data/services/conversation_global.service.dart';

class ConversationGlobalRepository {
  final ConversationGlobalService _conversationGlobalService =
      ConversationGlobalService();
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

  readMessage({required int roomId}) async {
    await _conversationGlobalService.readMessage(roomId: roomId);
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
      {required String roomId, required int page}) async {
    return await _conversationGlobalService.getConversation(
      roomId: roomId,
      page: page,
    );
  }

  Future<WrapResponse<SendTextRes>> sendTextMessage(
      {required String content, required int roomId}) async {
    return await _conversationGlobalService.sendTextMessage(
      content: content,
      roomId: roomId,
    );
  }

  Future<WrapResponse<SendVoidRes>> sendVoiceMessage(
      {required int roomId,
      required Uint8List recordData,
      required String fileName}) async {
    return await _conversationGlobalService.sendVoiceMessage(
        recordData: recordData, fileName: fileName, roomId: roomId);
  }

  Stream<int> listenNumberUnread(
      {required String roomId, required int userId}) {
    return _chatCollection
        .doc(roomId)
        .collection('joiner')
        .doc(userId.toString())
        .withConverter<JoinerModel>(
          fromFirestore: (snapshot, options) {
            return JoinerModel.fromJson(snapshot.data() ?? {});
          },
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) => event.data()?.totalUnreadMessage ?? 0);
  }

  Stream<String> listenNameUser({required String roomId}) {
    return _chatCollection
        .doc(roomId)
        .collection('joiner')
        .withConverter<JoinerModel>(
          fromFirestore: (snapshot, options) {
            return JoinerModel.fromJson(snapshot.data() ?? {});
          },
          toFirestore: (value, options) => value.toJson(),
        )
        .snapshots()
        .map((event) {
      var list = event.docChanges
          .where((element) =>
              element.type == DocumentChangeType.added ||
              element.type == DocumentChangeType.removed ||
              element.type == DocumentChangeType.modified)
          .map((e) {
        return e.doc.data() ?? JoinerModel();
      }).toList();
      String name = "";
      for (var element in list) {
        if (element.name != null && element.name != "") {
          name = "$name, ${element.name}";
        }
      }
      if (name.isNotEmpty) {
        name = name.substring(2);
      }
      return name;
    });
  }

  Stream<String> listenLastSenderName({required String roomId}) {
    return _chatCollection.doc(roomId).snapshots().map((event) {
      var map = event.data() ??{};
      return map['user_name_last_send'];
    });

    //     .collection('joiner')
    //     .withConverter<JoinerModel>(
    //       fromFirestore: (snapshot, options) {
    //         return JoinerModel.fromJson(snapshot.data() ?? {});
    //       },
    //       toFirestore: (value, options) => value.toJson(),
    //     )
    //     .snapshots()
    //     .map((event) {
    //   var list = event.docChanges
    //       .where((element) =>
    //           element.type == DocumentChangeType.added ||
    //           element.type == DocumentChangeType.removed ||
    //           element.type == DocumentChangeType.modified)
    //       .map((e) {
    //     return e.doc.data() ?? JoinerModel();
    //   }).toList();
    //   String name = "";
    //   for (var element in list) {
    //     if (element.name != null && element.name != "") {
    //       name = "$name, ${element.name}";
    //     }
    //   }
    //   if (name.isNotEmpty) {
    //     name = name.substring(2);
    //   }
    //   return name;
    // });
  }
}
