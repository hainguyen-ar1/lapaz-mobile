import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/call/room_call.res.dart';

class RoomRepo {
  final int roomId;
  final CollectionReference _collectionRoom =
      FirebaseFirestore.instance.collection('calls');

  RoomRepo({required this.roomId});

  Stream<RoomCallFirebase> listenRoomFirebase() {
    return _collectionRoom
        .doc(roomId.toString())
        .withConverter(
            fromFirestore: (snapshot, option) =>
                RoomCallFirebase.fromJson(snapshot.data() ?? {}),
            toFirestore: (value, option) => value.toJson())
        .snapshots()
        .map((event) => event.data() ?? RoomCallFirebase());
  }
}
