import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/idol/get_tablet.res.dart';
import 'package:lapaz/data/services/idol_services.dart';

class IdolRepo {
  final IdolServices _idolServices;

  IdolRepo({IdolServices? idolServices})
      : _idolServices = idolServices ?? IdolServices();

  Future<WrapResponse<GetTabletResponse>> getTabletAvilableForTalent(
      {required String storeId, required String zoneId}) async {
    final res = await _idolServices.getTabletAvilableForTalent(
        storeId: storeId, zoneId: zoneId);
    return res;
  }
}
