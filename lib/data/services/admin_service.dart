import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/data/model/admin/get_chat_room.res.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';
import 'package:lapaz/data/model/base/get_status_res.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/services/base_services.dart';

class AdminService extends BaseService {
  Future<WrapResponse<ListTabletAdmin>> getListTabletAdmin() async {
    var res = await get(
      route: '${buildType.name}/tablets',
      onConvert: (p0) => ListTabletAdmin.fromJson(p0 ?? {}),
    );
    return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(
                content: res?.message ?? MyError.getListTabletFailure),
        response: res ?? ListTabletAdmin());
  }

  Future<WrapResponse<GetChatRoomAdminRes>> getChatRoomAdmin(
      {required int userId, required RoomTypeEnum roomType}) async {
    var res = await get(
      route:
          '${buildType.name}/chat_rooms?room_type=${roomType.name}&user_id=$userId',
      onConvert: (p0) => GetChatRoomAdminRes.fromJson(p0 ?? {}),
    );
    return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.getRoomAdminFailure),
        response: res ?? GetChatRoomAdminRes());
  }

  Future<WrapResponse<GetChatRoomAdminRes>> getAllChatRoomAdmin(
      {required RoomTypeEnum roomType}) async {
    var res = await get(
      route: '${buildType.name}/chat_rooms?room_type=${roomType.name}',
      onConvert: (p0) => GetChatRoomAdminRes.fromJson(p0 ?? {}),
    );
    return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.getRoomAdminFailure),
        response: res ?? GetChatRoomAdminRes());
  }
}
