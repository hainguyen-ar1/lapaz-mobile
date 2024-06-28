import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/base/get_status_res.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/model/idol/get_room.res.dart';
import 'package:lapaz/data/model/idol/get_tablet.res.dart';
import 'package:lapaz/data/model/idol/get_zone.res.dart';
import 'package:lapaz/data/services/base_services.dart';

class IdolServices extends BaseService {
  Future<WrapResponse<GetTabletResponse>> getTabletAvilableForTalent(
      {required String storeId, required String zoneId}) async {
    var res = await get(
      route: 'talent/tablets?store_id=$storeId&zone_id=$zoneId',
      onConvert: (p0) => GetTabletResponse.fromJson(p0 ?? {}),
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
}
