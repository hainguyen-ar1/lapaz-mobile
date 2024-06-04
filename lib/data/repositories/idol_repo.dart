import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';
import 'package:lapaz/data/model/idol/get_tablet.res.dart';
import 'package:lapaz/data/model/idol/get_zone.res.dart';
import 'package:lapaz/data/services/idol_services.dart';

class IdolRepo {
  final IdolServices _idolServices;
  final CollectionReference _collectionUser =
      FirebaseFirestore.instance.collection('users');

  IdolRepo({IdolServices? idolServices})
      : _idolServices = idolServices ?? IdolServices();

  Future<WrapResponse<GetTabletResponse>> getTabletAvilableForTalent(
      {required String storeId, required String zoneId}) async {
    final res = await _idolServices.getTabletAvilableForTalent(
        storeId: storeId, zoneId: zoneId);
    return res;
  }

  Future<WrapResponse<GetZoneRes>> getZone({required String storeId}) async {
    final res = await _idolServices.getZone(storeId: storeId);
    return res;
  }

  Stream<UserFirebase> listenUserFirebase({required String userId}) {
    return _collectionUser
        .doc(userId)
        .withConverter(
            fromFirestore: (snapshot, option) =>
                UserFirebase.fromJson(snapshot.data() ?? {}),
            toFirestore: (user, option) => user.toJson())
        .snapshots()
        .map((event) {
      return event.data() ?? UserFirebase();
    });
  }
}
