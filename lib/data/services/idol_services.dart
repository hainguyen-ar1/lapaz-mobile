import 'dart:typed_data';
import 'package:http_parser/http_parser.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/base/get_status_res.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/idol/avatar.idol.model.dart';
import 'package:lapaz/data/model/idol/background.idol.model.dart';
import 'package:lapaz/data/model/idol/get.avatar.idol.dart';
import 'package:lapaz/data/model/idol/get.background.idol.dart';
import 'package:lapaz/data/model/idol/get.motion.idol.dart';
import 'package:lapaz/data/model/idol/get_room.res.dart';
import 'package:lapaz/data/model/idol/get_tablet.res.dart';
import 'package:lapaz/data/model/idol/get_zone.res.dart';
import 'package:lapaz/data/model/idol/motion.idol.model.dart';
import 'package:lapaz/data/model/idol/send.avatar.idol.model.dart';
import 'package:lapaz/data/model/idol/send.motion.idol.model.dart';
import 'package:lapaz/data/services/base_services.dart';

import '../model/idol/send.background.idol.model.dart';

class IdolServices extends BaseService {
  Future<WrapResponse<GetTabletResponse>> getTabletAvilableForTalent(
      {required String storeId, required String zoneId}) async {
    var res = await get(
      route: 'talent/tablets?store_id=$storeId&zone_id=$zoneId',
      onConvert: (p0) {
        print("p0p0p0p0p0: $p0");
        return GetTabletResponse.fromJson(p0 ?? {});
      },
    );
    return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.getTabletFailure),
        response: res ?? GetTabletResponse());
  }

  Future<WrapResponse<GetZoneRes>> getZone({required String storeId}) async {
    var res = await get(
      route: 'talent/zones?store_id=$storeId',
      onConvert: (p0) => GetZoneRes.fromJson(p0 ?? {}),
    );
    return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.getZoneFailure),
        response: res ?? GetZoneRes());
  }

  Future<WrapResponse<GetRoomResponse>> getRoom(
      {required String tabletId, required RoomTypeEnum roomType}) async {
    var res = await get(
      route:
          '${buildType.name}/chat_rooms?user_id=$tabletId&room_type=${roomType.name}',
      onConvert: (p0) => GetRoomResponse.fromJson(p0 ?? {}),
    );

    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess()
          : StatusError(content: res?.message ?? MyError.getRoomFailure),
      response: res ?? GetRoomResponse(),
    );
  }

  Future<AvatarIdolModel?> uploadAvater({
    required Uint8List fileBytesVrm,
    required String fileNameVrm,
    required Uint8List fileBytesImage,
    required String fileNameImage,
  }) async {
    try {
      var response = await sendVrmFileWed<SendAvatarIdol>(
        path: 'talent/vrms/upload_idol',
        fileBytesVrm: fileBytesVrm,
        fileNameVrm: fileNameVrm,
        fileBytesImage: fileBytesImage,
        fileNameImage: fileNameImage,
        onConvert: (p0) {
          print("object: $p0");
          return SendAvatarIdol.fromJson(p0 ?? {});
        },
      );
      return response?.data;
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  Future<List<AvatarIdolModel>> getListAvatar() async {
    try {
      var response = await get(
        route: 'talent/vrms/idols',
        onConvert: (p0) => GetAvatarIdolResponse.fromJson(p0 ?? {}),
      );
      return response?.data ?? [];
    } catch (e) {
      print("Error: $e");
      return [];
    }
  }

  Future<bool> changeIdol(
      {int? idolId, required String roomId, required String idolName}) async {
    try {
      var response = await postWithBody(
        api: 'talent/calls/$roomId/change_idol',
        body: {"idol_name": idolName, "idol_id": idolId},
        onConvert: (p0) {
          print("data: $p0");
          return GetAvatarIdolResponse.fromJson(p0 ?? {});
        },
      );
      return response?.status == StatusRes.success;
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  Future<List<MotionIdolModel>> getListMotion(int idolId) async {
    try {
      var response = await get(
        route: 'talent/vrms/motions?idol_id=$idolId',
        onConvert: (p0) => GetMotionIdolResponse.fromJson(p0 ?? {}),
      );
      return response?.data ?? [];
    } catch (e) {
      print("Error: $e");
      return [];
    }
  }

  Future<MotionIdolModel?> uploadMotion(
      {required String fileName,
      required Uint8List fileBytes,
      required int idolId}) async {
    try {
      var response = await sendFileFromWeb<SendMotionIdol>(
        path: 'talent/vrms/upload_motion',
        fileBytes: fileBytes,
        fileName: fileName,
        body: {"idol_id": idolId.toString()},
        onConvert: (p0) {
          print("object: $p0");
          return SendMotionIdol.fromJson(p0 ?? {});
        },
      );
      return response?.data;
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  Future<BackgroundIdolModel?> uploadBackground(
      {required String fileName, required Uint8List fileBytes}) async {
    try {
      var response = await sendFileFromWeb<SendBackgroundIdol>(
        path: 'talent/vrms/upload_background',
        fileBytes: fileBytes,
        fileName: fileName,
        contentType: MediaType('image', fileName.split('.').last),
        body: {},
        onConvert: (p0) {
          print("object: $p0");
          return SendBackgroundIdol.fromJson(p0 ?? {});
        },
      );
      return response?.data;
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  Future<List<BackgroundIdolModel>> getListBackground() async {
    try {
      var response = await get(
        route: 'talent/vrms/backgrounds',
        onConvert: (p0) => GetBackgroundIdolResponse.fromJson(p0 ?? {}),
      );
      return response?.data ?? [];
    } catch (e) {
      print("Error: $e");
      return [];
    }
  }

  Future<bool> changeBackground(
      {int? backgroundId, required String roomId}) async {
    try {
      var response = await postWithBody(
        api: 'talent/calls/$roomId/change_background',
        body: {"background_id": backgroundId},
        onConvert: (p0) {
          print("data: $p0");
          return GetAvatarIdolResponse.fromJson(p0 ?? {});
        },
      );
      return response?.status == StatusRes.success;
    } catch (e) {
      print("Error: $e");
      return false;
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

  report({required int tabletId}) async{
    try {
      await postWithBody(
        api: '${buildType.name}/tablets/report?tablet_id=$tabletId',
        body: {},
      );
    } catch (e) {
      print("Error: $e");
    }
  }

  Future<WrapResponse<GetTabletResponse>> getStoreTablets(
      {required String storeId}) async {
    var res = await get(
      route: 'talent/tablets/store_tablets?store_id=$storeId',
      onConvert: (p0) {
        return GetTabletResponse.fromJson(p0 ?? {});
      },
    );
    return WrapResponse(
        statusResponse: isStatusSuccess(status: res?.status)
            ? StatusSucess()
            : StatusError(content: res?.message ?? MyError.getTabletFailure),
        response: res ?? GetTabletResponse());
  }
}
