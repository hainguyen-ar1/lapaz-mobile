// ignore_for_file: empty_catches, deprecated_member_use

import 'dart:convert';

import 'package:lapaz/const/strings/my_error.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/base/simp.res.dart';
import 'package:lapaz/data/model/base/simp_response.dart';
import 'package:lapaz/data/model/base/status_error.dart';
import 'package:lapaz/data/model/base/status_success.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/base/get_status_res.dart';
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
    // login2();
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

  Future<WrapResponse<SimpRes>> dontDistribute() async {
    var res = await postWithBody(
      api: 'tablet/dont_distrub',
      body: {},
      onConvert: (p0) => SimpRes.fromJson(p0 ?? {}),
    );
    if (res?.status == StatusRes.success) {
      return WrapResponse(
          statusResponse: StatusSucess(), response: res ?? SimpRes());
    } else {
      return WrapResponse(
          statusResponse: StatusError(content: MyError.dontDistributeFailure),
          response: SimpRes());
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

  callHadGuest() async {
    try {
      await postWithBody(
        api: 'tablet/had_guest',
        body: {},
        onConvert: (p0) {
          print("had_guest: ${p0}");
        },
      );
    } catch (e) {
      print("Error callHadGuest: $e");
    }
  }

  callStaff() async {
    await postWithBody(
      api: 'tablet/call_staff',
      body: {},
      onConvert: (p0) {
        print("call_staff: ${p0}");
      },
    );
  }
}
