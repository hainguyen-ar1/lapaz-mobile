import 'package:lapaz/data/model/base_service_model/simp_response.dart';
import 'package:lapaz/data/model/login/response.user.model.dart';
import 'package:lapaz/data/services/order_services.dart';

class OrderReposisotry {
  final OrderServices _orderService;

  OrderReposisotry({OrderServices? orderService})
      : _orderService = orderService ?? OrderServices();

  Future<ResponseModel<SimpResponse>> getDishe() async {
    return await _orderService.getDishe();
  }
}
