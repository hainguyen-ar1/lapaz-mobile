import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/admin/get_chat_room.res.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';
import 'package:lapaz/data/model/admin/send.template.message.res.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';
import 'package:lapaz/data/services/admin_service.dart';

import '../model/admin/get.template.message.res.dart';

class AdminRepo {
  final AdminService _adminService = AdminService();
  final CollectionReference _collectionUser =
      FirebaseFirestore.instance.collection('users');

  Future<WrapResponse<GetChatRoomAdminRes>> getChatRoomAdmin(
      {required int userId, required RoomTypeEnum roomType}) async {
    return await _adminService.getChatRoomAdmin(
        userId: userId, roomType: roomType);
  }

  Future<WrapResponse<GetChatRoomAdminRes>> getAllChatRoomAdmin(
      {required RoomTypeEnum roomType}) async {
    return await _adminService.getAllChatRoomAdmin(roomType: roomType);
  }

  Future<WrapResponse<ListTabletAdmin>> getListTabletAdmin() async {
    return await _adminService.getListTabletAdmin();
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
      print('---event.data(): ${event.data()?.zone}');
      return event.data() ?? UserFirebase();
    });
  }
  Future<WrapResponse<GetTemplateMessage>> getTemplateMessage(
      {required RoomTypeEnum roomType}) async {
    return await _adminService.getTemplateMessage(roomType: roomType);
  }

  Future<WrapResponse<SendTemplateMessage>> addNewTemplate(
      {required String name,
      required String content,
      required String roomType}) async {
    return await _adminService.addNewTemplate(
        name: name, content: content, roomType: roomType);
  }

  Future<WrapResponse<SendTemplateMessage>> editTemplate(
      {required int id,
      required String name,
      required String content,
      required String roomType}) async {
    return await _adminService.editTemplate(
        id: id, name: name, content: content, roomType: roomType);
  }

  Future<WrapResponse> deleteTemplate({required int id}) async {
    return await _adminService.deleteTemplate(
      id: id,
    );
  }

  acceptNotification({required int tabletId}) async{
    await _adminService.acceptNotification(tabletId: tabletId);
  }
  
  Future<TabletItemAdmin?> getTabletItemAdmin({required int tabletId}) async {
    return await _adminService.getTabletItemAdmin(tabletId: tabletId);
  }

  callKitchen({required int tabletId}) async{
    await _adminService.callKitchen(tabletId: tabletId);
  }
}
