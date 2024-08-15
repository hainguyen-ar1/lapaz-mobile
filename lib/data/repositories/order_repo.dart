import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/data/model/base/simp.res.dart';
import 'package:lapaz/data/model/base/simp_response.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/firebase/users_firebase.dart';
import 'package:lapaz/data/model/login/response.user.model.dart';
import 'package:lapaz/data/model/order/category_lv1.res.dart';
import 'package:lapaz/data/model/order/category_lv2.res.dart';
import 'package:lapaz/data/model/order/category_lv3.res.dart';
import 'package:lapaz/data/model/order/history_order.res.dart';
import 'package:lapaz/data/model/order/list_order.create.dart';
import 'package:lapaz/data/model/order/payment.req.dart';
import 'package:lapaz/data/model/order/payment.res.dart';
import 'package:lapaz/data/model/order/search_by_jan.res.dart';
import 'package:lapaz/data/model/order/search_product.res.dart';
import 'package:lapaz/data/services/order_services.dart';

class OrderReposisotry {
  final OrderServices _orderService;
  final CollectionReference _collectionUser =
      FirebaseFirestore.instance.collection('users');

  OrderReposisotry({OrderServices? orderService})
      : _orderService = orderService ?? OrderServices();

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

  Future<UserFirebase> getUserFirebase({required String userId}) async {
    final snapshot = await _collectionUser
        .doc(userId)
        .withConverter(
            fromFirestore: (snapshot, option) =>
                UserFirebase.fromJson(snapshot.data() ?? {}),
            toFirestore: (user, option) => user.toJson())
        .get();

    return snapshot.data() ?? UserFirebase();
  }

  Future<ResponseModel<SimpResponse>> getDishe() async {
    return await _orderService.getDishe();
  }

  Future<WrapResponse<CategoryLv1Res>> getCateLv1() async {
    return await _orderService.getCateLv1();
  }

  Future<WrapResponse<CategoryLv2Res>> getCateLv2(
      {required int genresId}) async {
    return await _orderService.getCateLv2(genresId: genresId);
  }

  Future<WrapResponse<CategoryLv3Res>> getCateLv3(
      {required int genresId, required int categoriesId}) async {
    return await _orderService.getCateLv3(
        genresId: genresId, categoriesId: categoriesId);
  }

  Future<WrapResponse<SimpRes>> createOrder(
      {required List<OrderCreate> listCreate}) async {
    return await _orderService.createOrder(createList: listCreate);
  }

  Future<WrapResponse<HistoryOrderRes>> getHistoryOrder() async {
    return await _orderService.getHistoryOrder();
  }

  Future<WrapResponse<SearchProductRes>> searchProduct(
      {required String keyword}) async {
    return await _orderService.searchProduct(keyword: keyword);
  }

  Future<WrapResponse<SearchByJanRes>> searchByJan(
      {required String janCode}) async {
    return await _orderService.searchByJan(janCode: janCode);
  }

  Future<WrapResponse<PaymentRes>> payment(
      {required PaymentReq paymentReq}) async {
    return await _orderService.payment(req: paymentReq);
  }

  Future<WrapResponse<SimpRes>> paymentLate() async {
    return await _orderService.paymentLate();
  }

  Stream<int> listenUserLastOrder({required String userId}) {
    return _orderService.listenUserLastOrder(userId: userId);
  }
}
