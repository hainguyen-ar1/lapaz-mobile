import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';

class FirebaseRepo {
  final CollectionReference<Map<String, dynamic>> _userCollecotion;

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
}
