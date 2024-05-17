// ignore_for_file: empty_catches, deprecated_member_use
import 'dart:io';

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

  Future<ResponseModel<UserModel>> logInWithEmailAndPassword(
      String email, String password) async {
    ResponseModel<UserModel> responseUserModel = ResponseModel<UserModel>();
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
      if (responseData != null &&
          responseData.token != null &&
          responseData.token != "") {
        responseUserModel = await getUserModel(responseData.token!);
      } else if (responseData?.status != null &&
          responseData?.status == "error") {
        responseUserModel.errorModel = ErrorModel(
          title: responseData?.message,
          content: responseData?.detail,
        );
        return responseUserModel;
      }
    } catch (e) {
      responseUserModel.errorModel = ErrorModel(
        title: "",
        content: "",
      );
    }
    return responseUserModel;
  }

  Future<ResponseModel<UserModel>> getUserModel(String token) async {
    ResponseModel<UserModel> responseUserModel = ResponseModel();
    try {
      // await saveToken(token);
      return ResponseModel(
          response: const UserModel(
        id: 1,
        nickName: 'hainugyen',
      ));
    } catch (e) {}
    return responseUserModel;
  }
}
