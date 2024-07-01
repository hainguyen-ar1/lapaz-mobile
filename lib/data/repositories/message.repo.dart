import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';

class MessageRepo {
  final int roomId;
  final int messId;
  final CollectionReference _collectionChat =
      FirebaseFirestore.instance.collection('chats');

  MessageRepo({required this.roomId, required this.messId});

  Stream<ItemConversation> listenMessageFirebase() {
    return _collectionChat
        .doc(roomId.toString())
        .collection('messages')
        .doc(messId.toString())
        .withConverter(
            fromFirestore: (snapshot, option) =>
                ItemConversation.fromJson(snapshot.data() ?? {}),
            toFirestore: (value, option) => value.toJson())
        .snapshots()
        .map((event) => event.data() ?? ItemConversation());
  }
}
