import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';

class FirebaseRepo {
  final CollectionReference<Map<String, dynamic>> _userCollecotion;

  final CollectionReference<Map<String, dynamic>> _settingCollecotion =
      FirebaseFirestore.instance.collection('settings');
  final CollectionReference<Map<String, dynamic>> _callCollecotion =
      FirebaseFirestore.instance.collection('calls');

  FirebaseRepo({CollectionReference<Map<String, dynamic>>? userCollecotion})
      : _userCollecotion =
            userCollecotion ?? FirebaseFirestore.instance.collection('users');

  Stream<UserFirebase> userFirebaseStream(String id) {
    return _userCollecotion
        .doc(id)
        .withConverter(
            fromFirestore: (snapshot, option) =>
                UserFirebase.fromJson(snapshot.data() ?? {}),
            toFirestore: (value, option) => value.toJson())
        .snapshots()
        .map((event) => event.data() ?? UserFirebase());
  }

  Stream<StatusUserFirebase> listenStatusUserFirebaseStream(String id) {
    return _userCollecotion
        .doc(id)
        .withConverter(
            fromFirestore: (snapshot, option) =>
                UserFirebase.fromJson(snapshot.data() ?? {}),
            toFirestore: (value, option) => value.toJson())
        .snapshots()
        .map((event) => event.data()?.status ?? StatusUserFirebase.available);
  }

  Stream<String?> listenImageBackground() {
    return _settingCollecotion
        .doc("background")
        .withConverter<String?>(
          fromFirestore: (snapshot, options) {
            if (snapshot.data()?.containsKey('image') ?? false) {
              return snapshot.data()?['image'];
            }
            return null;
          },
          toFirestore: (value, options) => {"image": value},
        )
        .snapshots()
        .map((event) => event.data());
  }

  Stream<String?> listenImageBackgroundCall(String callId) {
    return _callCollecotion
        .doc(callId)
        .withConverter<String?>(
          fromFirestore: (snapshot, options) {
            if (snapshot.data()?.containsKey('background_image') ?? false) {
              return snapshot.data()?['background_image'];
            }
            return null;
          },
          toFirestore: (value, options) => {"background_image": value},
        )
        .snapshots()
        .map((event) => event.data());
  }

  Stream<StatusIdolType?> listenIdolCall({required String roomId}) {
    return _callCollecotion
        .doc(roomId)
        .withConverter<StatusIdolType?>(
          fromFirestore: (snapshot, options) {
            if (snapshot.data()?.containsKey('status_idol') ?? false) {
              return StatusIdolType(
                  isCache: snapshot.metadata.isFromCache,
                  statusIdol: snapshot.data()?['status_idol']);
            }

            return null;
          },
          toFirestore: (value, options) => {"status_idol": value},
        )
        .snapshots(includeMetadataChanges: false)
        .map((event) => event.data());
  }

  Stream<String?> listenIdolCallStatus({required String roomId}) {
    return _callCollecotion
        .doc(roomId)
        .withConverter<String?>(
          fromFirestore: (snapshot, options) {
            if (snapshot.data()?.containsKey('status') ?? false) {
              return snapshot.data()?['status'];
            }
            return null;
          },
          toFirestore: (value, options) => {"status": value},
        )
        .snapshots()
        .map((event) => event.data());
  }
}

class StatusIdolType {
  final bool isCache;
  final int statusIdol;

  StatusIdolType({required this.isCache, required this.statusIdol});
}
