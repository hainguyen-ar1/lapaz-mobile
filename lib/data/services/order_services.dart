import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/data/model/base/get_status_res.dart';
import 'package:lapaz/data/model/base/simp.res.dart';
import 'package:lapaz/data/model/base/simp_response.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/error/error.model.dart';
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
import 'package:lapaz/data/services/base_services.dart';

class OrderServices extends BaseService {
  final CollectionReference _collectionUser =
      FirebaseFirestore.instance.collection('users');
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

  Future<WrapResponse<CategoryLv1Res>> getCateLv1() async {
    var res = await get(
      route: 'tablet/genres',
      onConvert: (p0) => CategoryLv1Res.fromJson(p0 ?? {}),
    );

    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess()
          : StatusError(content: res?.message ?? MyError.getCateLv1Failure),
      response: res ?? CategoryLv1Res(),
    );
  }

  Future<WrapResponse<CategoryLv2Res>> getCateLv2(
      {required int genresId}) async {
    var res = await get(
      route: 'tablet/categories?genres_id=$genresId',
      onConvert: (p0) => CategoryLv2Res.fromJson(p0 ?? {}),
    );

    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess()
          : StatusError(content: res?.message ?? MyError.getCateLv2Failure),
      response: res ?? CategoryLv2Res(),
    );
  }

  Future<WrapResponse<CategoryLv3Res>> getCateLv3(
      {required int genresId, required int categoriesId}) async {
    var res = await get(
      route: 'tablet/products?genres_id=$genresId&category_id=$categoriesId',
      onConvert: (p0) => CategoryLv3Res.fromJson(p0 ?? {}),
    );

    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess()
          : StatusError(content: res?.message ?? MyError.getCateLv3Failure),
      response: res ?? CategoryLv3Res(),
    );
  }

  Future<WrapResponse<SimpRes>> createOrder(
      {required List<OrderCreate> createList}) async {
    Map<String, dynamic> jsonMap = {
      'orders': createList.map((order) => order.toJson()).toList(),
    };

    var res = await postWithBody(
      api: 'tablet/orders',
      body: jsonMap,
      onConvert: (p0) => SimpRes.fromJson(p0 ?? {}),
    );

    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess(
              content: res?.message ??
                  res?.messages ??
                  StringContent.successDefault.text)
          : StatusError(
              content:
                  res?.message ?? res?.messages ?? MyError.createOrderFailure),
      response: res ?? SimpRes(),
    );
  }

  Future<WrapResponse<HistoryOrderRes>> getHistoryOrder() async {
    var res = await get(
        route: 'tablet/orders/histories',
        onConvert: (p0) => HistoryOrderRes.fromJson(p0 ?? {}));
    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess(
              content: res?.message ?? StringContent.successDefault.text)
          : StatusError(
              content: res?.message ?? MyError.getHistoryOrderFailure),
      response: res ?? HistoryOrderRes(),
    );
  }

  Future<WrapResponse<SearchProductRes>> searchProduct(
      {required String keyword}) async {
    var res = await get(
      route: 'tablet/products/search?keyword=$keyword',
      onConvert: (p0) => SearchProductRes.fromJson(p0 ?? {}),
    );

    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess(content: res?.message ?? '')
          : StatusError(content: res?.message ?? MyError.searchProductFailure),
      response: res ?? SearchProductRes(),
    );
  }

  Future<WrapResponse<SearchByJanRes>> searchByJan(
      {required String janCode}) async {
    var res = await get(
      route: 'tablet/products/find_by_jan_code?jan_code=$janCode',
      onConvert: (p0) => SearchByJanRes.fromJson(p0 ?? {}),
    );

    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess(content: res?.message ?? '')
          : StatusError(content: res?.message ?? MyError.searchProductFailure),
      response: res ?? SearchByJanRes(),
    );
  }

  Future<WrapResponse<PaymentRes>> payment({required PaymentReq req}) async {
    var res = await postWithBody(
        api: 'tablet/payment',
        body: req.toJson(),
        onConvert: (p0) => PaymentRes.fromJson(p0 ?? {}));

    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess(content: res?.message ?? '')
          : StatusError(content: res?.message ?? MyError.paymentFailure),
      response: res ?? PaymentRes(),
    );
  }

  Future<WrapResponse<SimpRes>> paymentLate() async {
    var res = await postWithBody(
      api: 'tablet/wait_payment',
      body: {},
      onConvert: (p0) => SimpRes.fromJson(p0 ?? {}),
    );

    return WrapResponse(
      statusResponse: isStatusSuccess(status: res?.status)
          ? StatusSucess(content: res?.message ?? '')
          : StatusError(content: res?.message ?? MyError.paymentLateFailure),
      response: res ?? SimpRes(),
    );
    // await Future.delayed(Duration(seconds: 2));
    // return WrapResponse(
    //     statusResponse:
    //         StatusResponse(status: StatusRes.error.name, content: 'ontent err'),
    //     response: SimpRes(
    //       message: 'StringContent.paymentLateSuccess.text',
    //     ));
  }

  Stream<int> listenUserLastOrder({required String userId}) {
    return _collectionUser
        .doc(userId)
        .withConverter(
            fromFirestore: (snapshot, option) {
              if (snapshot.data() != null &&
                  snapshot.data()!.containsKey("last_order_id")) {
                return snapshot.data()!['last_order_id'] ?? 0;
              } else {
                return 0;
              }
            },
            toFirestore: (value, option) => {'last_order_id': value})
        .snapshots()
        .map((event) {
      return event.data() ?? 0;
    });
  }
}
