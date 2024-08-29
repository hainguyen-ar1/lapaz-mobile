import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';
import 'package:lapaz/data/model/idol/avatar.idol.model.dart';
import 'package:lapaz/data/model/idol/background.idol.model.dart';
import 'package:lapaz/data/model/idol/get_room.res.dart';
import 'package:lapaz/data/model/idol/get_tablet.res.dart';
import 'package:lapaz/data/model/idol/get_zone.res.dart';
import 'package:lapaz/data/model/idol/motion.idol.model.dart';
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

  Future<WrapResponse<GetRoomResponse>> getRoom(
      {required String tabletId, required RoomTypeEnum roomType}) async {
    final res =
        await _idolServices.getRoom(tabletId: tabletId, roomType: roomType);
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

  Future<AvatarIdolModel?> uploadAvater({
    required Uint8List fileBytesVrm,
    required String fileNameVrm,
    required Uint8List fileBytesImage,
    required String fileNameImage,
  }) async {
    return await _idolServices.uploadAvater(
      fileBytesVrm: fileBytesVrm,
      fileNameVrm: fileNameVrm,
      fileBytesImage: fileBytesImage,
      fileNameImage: fileNameImage,
    );
  }

  Future<List<AvatarIdolModel>> getListAvatar() async {
    return await _idolServices.getListAvatar();
  }

  Future<bool> changeIdol(
      {int? idolId, required String roomId, required String idolName}) async {
    return await _idolServices.changeIdol(
        idolId: idolId, roomId: roomId, idolName: idolName);
  }

  Future<List<MotionIdolModel>> getListMotion(int idolId) async {
    return await _idolServices.getListMotion(idolId);
  }

  Future<MotionIdolModel?> uploadMotion(
      {required String fileName,
      required Uint8List fileBytes,
      required int idolId}) async {
    return await _idolServices.uploadMotion(
        fileName: fileName, fileBytes: fileBytes, idolId: idolId);
  }

  Future<BackgroundIdolModel?> uploadBackground(
      {required String fileName, required Uint8List fileBytes}) async {
    return await _idolServices.uploadBackground(
        fileName: fileName, fileBytes: fileBytes);
  }

  Future<List<BackgroundIdolModel>> getListBackground() async {
    return await _idolServices.getListBackground();
  }

  Future<bool> changeBackground(
      {int? backgroundId, required String roomId}) async {
    return await _idolServices.changeBackground(
        backgroundId: backgroundId, roomId: roomId);
  }

  callKitchen({required int tabletId}) async {
    await _idolServices.callKitchen(tabletId: tabletId);
  }

  report({required int tabletId}) async {
    await _idolServices.report(tabletId: tabletId);
  }

  Future<WrapResponse<GetTabletResponse>> getStoreTablets(
      {required String storeId}) async {
    return await _idolServices.getStoreTablets(storeId: storeId);
  }
}
