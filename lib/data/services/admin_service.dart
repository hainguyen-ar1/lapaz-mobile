import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/data/model/admin/get_chat_room.res.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';
import 'package:lapaz/data/model/admin/send.template.message.res.dart';
import 'package:lapaz/data/model/base/get_status_res.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/services/base_services.dart';

import '../model/admin/get.template.message.res.dart';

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

  Future<WrapResponse<GetTemplateMessage>> getTemplateMessage(
      {required RoomTypeEnum roomType}) async {
    var res = await get(
      route: '${buildType.name}/templates?room_type=${roomType.name}',
      onConvert: (p0) {
        print("data: ${p0}");
        return GetTemplateMessage.fromJson(p0 ?? {});
      },
    );
    return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.getRoomAdminFailure),
        response: res ?? GetTemplateMessage());
  }

  Future<WrapResponse<SendTemplateMessage>> addNewTemplate(
      {required String name,
      required String content,
      required String roomType}) async {
    try {
      var res = await postWithBody(
        api: '${buildType.name}/templates',
        body: {
          "name": name,
          "content": content,
          "room_type": roomType,
        },
        onConvert: (p0) {
          print("data: $p0");
          return SendTemplateMessage.fromJson(p0 ?? {});
        },
      );
      return WrapResponse(
          statusResponse: isStatusSuccess(status: res?.status)
              ? StatusSucess()
              : StatusError(
                  content: res?.message ?? MyError.getRoomAdminFailure),
          response: res ?? SendTemplateMessage());
    } catch (e) {
     return WrapResponse(
      statusResponse: StatusError(content: e.toString()),
      response:SendTemplateMessage(),
     );
    }
  }

  Future<WrapResponse<SendTemplateMessage>> editTemplate(
      {required int id,
      required String name,
      required String content,
      required String roomType}) async {
   try {
     var res = await put(
      api: '${buildType.name}/templates/$id',
      body: {
        "name": name,
        "content": content,
        "room_type": roomType,
      },
      onConvert: (p0) {
        print("data: $p0");
        return SendTemplateMessage.fromJson(p0 ?? {});
      },
    );
    return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.getRoomAdminFailure),
        response: res ?? SendTemplateMessage());
   }catch(e){
     return WrapResponse(
      statusResponse: StatusError(content: e.toString()),
      response:SendTemplateMessage(),
     );
   }
  }

  Future<WrapResponse> deleteTemplate({required int id}) async {
    var res = await postWithBody(
      api: '${buildType.name}/templates/$id/delete',
      body: {},
      onConvert: (p0) {
        print("data: $p0");
        return SendTemplateMessage.fromJson(p0 ?? {});
      },
    );
    return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.getRoomAdminFailure),
        response: "");
  }

  acceptNotification({required int tabletId}) async {
     try{
      await postWithBody(
      api: '${buildType.name}/tablets/accept_notification?tablet_id=$tabletId',
      body: {},
    );
     }catch (e) {
      print("Error: $e");
     }
  }

  Future<TabletItemAdmin?> getTabletItemAdmin({required int tabletId}) async {
    try {
      var res = await get<GetTabletAdmin>(
        route: '${buildType.name}/tablets/notifications?tablet_id=$tabletId',
        onConvert: (p0) => GetTabletAdmin.fromJson(p0 ?? {}),
      );
      return res?.data;
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  callKitchen({required int tabletId}) async {
    try {
      await postWithBody(
        api: '${buildType.name}/tablets/call_kitchen?tablet_id=$tabletId',
        body: {},
      );
    } catch (e) {
      print("Error: $e");
    }
  }
}
