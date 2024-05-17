import 'package:lapaz/data/model/base_service_model/simp_response.dart';
import 'package:lapaz/data/model/error/error.model.dart';
import 'package:lapaz/data/model/login/response.user.model.dart';
import 'package:lapaz/data/services/base_services.dart';

class OrderServices extends BaseService {
  Future<ResponseModel<SimpResponse>> getDishe() async {
    ResponseModel<SimpResponse> responseOrderModel =
        ResponseModel<SimpResponse>();
    try {
      var responseData = await get(
        route: 'order',
        onConvert: (p0) => SimpResponse.fromMap(p0 ?? {}),
      );
      if (responseData != null) {
        responseOrderModel.response = responseData;
      }
    } catch (e) {
      responseOrderModel.errorModel = ErrorModel(
        title: "error",
        content: "$e",
      );
    }
    return responseOrderModel;
  }
}
