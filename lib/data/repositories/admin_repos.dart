import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/admin/get_chat_room.res.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';
import 'package:lapaz/data/services/admin_service.dart';

class AdminRepo {
  final AdminService _adminService = AdminService();
  final CollectionReference _collectionUser =
      FirebaseFirestore.instance.collection('users');
  Future<WrapResponse<GetChatRoomAdminRes>> getChatRoomAdmin(
      {required int userId, required RoomTypeEnum roomType}) async {
    return await _adminService.getChatRoomAdmin(
        userId: userId, roomType: roomType);
  }

  Future<WrapResponse<GetConversationRes>> getConversationAdmin(
      {required int chatRoom}) async {
    return await _adminService.getConversationAdmin(chatRoom: chatRoom);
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
}
