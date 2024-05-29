// ignore_for_file: empty_catches, deprecated_member_use

import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/base_service_model/enum_base.dart';
import 'package:lapaz/data/model/base_service_model/get_status_res.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/data/model/error/error.exception.dart';
import 'package:lapaz/data/model/login/response/get_user.res.dart';
import 'package:lapaz/data/model/login/response/login.res.dart';
import 'package:lapaz/data/services/base_services.dart';

class ServiceUser extends BaseService {
  Future<WrapResponse<LoginResponse>> login(
      {required String email,
      required String password,
      required TypeUserLogin type}) async {
    try {
      var res = await postWithBody(
        api: 'auth/login',
        body: {
          "user": {
            "login_id": email,
            "password": password,
            "user_type": type.name
          }
        },
        timeOut: 50,
        onConvert: (p0) => LoginResponse.fromJson(p0 ?? {}),
      );
      if (res?.token != null) {
        return WrapResponse(
            statusResponse: StatusSucess(), response: res ?? LoginResponse());
      } else {
        return WrapResponse(
            statusResponse:
                StatusError(content: res?.message ?? MyError.loginFailure),
            response: LoginResponse());
      }
    } on ErrorLoginException {
      rethrow;
    } catch (e) {
      throw Exception();
    }
  }

  Future<WrapResponse<GetUserResponse>> getUserModel() async {
    var res = await get(
      route: 'users',
      onConvert: (p0) => GetUserResponse.fromJson(p0 ?? {}),
    );
    if (getStatusRes(status: res?.status) == StatusRes.success) {
      return WrapResponse(
          statusResponse: StatusSucess(), response: res ?? GetUserResponse());
    } else {
      return WrapResponse(
          statusResponse: StatusError(content: MyError.getUserFailure),
          response: GetUserResponse());
    }
  }
}
