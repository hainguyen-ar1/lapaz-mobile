// ignore_for_file: empty_catches, deprecated_member_use
import 'dart:io';

import 'package:lapaz/data/model/base/status_response.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/base_service_model/enum_base.dart';
import 'package:lapaz/data/model/error/error.exception.dart';
import 'package:lapaz/data/model/error/error.model.dart';
import 'package:lapaz/data/model/login/login.res.dart';
import 'package:lapaz/data/model/login/response.login.model.dart';
import 'package:lapaz/data/model/login/response.user.model.dart';
import 'package:lapaz/data/model/login/user.model.dart';
import 'package:lapaz/data/services/base_services.dart';

class ServiceUser extends BaseService {
  // saveToken(String token) async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setString(keyToken, token);
  // }

  Future<LoginResponse> login(
      {required String email, required String password}) async {
    try {
      var res = await postWithBody(
        api: 'users/sign_in',
        body: {"email": email, "password": password},
        onConvert: (p0) => LoginResponse.fromMap(p0 ?? {}),
      );
      if (res?.data != null) {
        return res ?? LoginResponse();
      }
      throw ErrorLoginException(res?.message ?? '');
    } on ErrorLoginException {
      rethrow;
    } catch (e) {
      throw Exception();
    }
  }

  Future<WrapResponse<UserModel>> logInWithEmailAndPassword(
      String email, String password) async {
    WrapResponse<UserModel> responseUserModel = WrapResponse<UserModel>();
    Map<String, String> requestBodyLogin = {
      "email": email,
      "password": password
    };
    try {
      var responseData = await post<ResponseLoginModel>(
        api: "auth/login",
        body: requestBodyLogin,
        timeout: 50,
        onConvert: (data) {
          return ResponseLoginModel.fromJson(data ?? {});
        },
      );
      responseUserModel.statusResponse = StatusResponse(
        status: StatusRes.success.text,
        title: responseData?.message ?? 'Success',
        content: responseData?.detail ?? 'login ok',
      );
      return responseUserModel;

      // if (responseData != null &&
      //     responseData.token != null &&
      //     responseData.token != "") {
      //   responseUserModel = await getUserModel(responseData.token!);
      // } else {
      //   responseUserModel.statusResponse = StatusResponse(
      //     title: responseData?.message ?? 'Error',
      //     content: responseData?.detail ?? 'Login - An unknown error',
      //   );

      //   return responseUserModel;
      // }
    } catch (e) {
      responseUserModel.statusResponse = StatusResponse(
        title: "Error",
        content: "Login - An unknown error",
      );
    }
    return responseUserModel;
  }

  Future<WrapResponse<UserModel>> getUserModel(String token) async {
    WrapResponse<UserModel> responseUserModel = WrapResponse();
    try {
      // await saveToken(token);
      return WrapResponse(
          response: const UserModel(
        id: 1,
        nickName: 'hainguyen',
      ));
    } catch (e) {}
    return responseUserModel;
  }
}
