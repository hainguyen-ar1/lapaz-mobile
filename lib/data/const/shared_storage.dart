import 'package:shared_preferences/shared_preferences.dart';

class PrefUtil {
  static late final SharedPreferences preferences;
  static bool _init = false;
  static Future init() async {
    if (_init) return;
    preferences = await SharedPreferences.getInstance();
    _init = true;
    return preferences;
  }

  static setValue(String key, Object value) {
    switch (value.runtimeType) {
      case String:
        preferences.setString(key, value as String);
        break;
      case bool:
        preferences.setBool(key, value as bool);
        break;
      case int:
        preferences.setInt(key, value as int);
        break;
      default:
    }
  }

  static Object getValue(String key, Object defaultValue) {
    switch (defaultValue.runtimeType) {
      case String:
        return preferences.getString(key) ?? defaultValue;
      case bool:
        return preferences.getBool(key) ?? defaultValue;
      case int:
        return preferences.getInt(key) ?? defaultValue;
      default:
        return defaultValue;
    }
  }

  static String? getToken() {
    return preferences.getString('token');
  }

  static String? getCurrentPath() {
    return preferences.getString('current_path');
  }

  static setToken({required String token}) async {
    await preferences.setString('token', token);
  }

  static setUserLogin({required String userLogin}) async {
    await preferences.setString('user_login', userLogin);
  }

  static String? getUserLogin() {
    return preferences.getString('user_login');
  }

  static setBuildType({required String buildType}) async {
    await preferences.setString('build_type', buildType);
  }

  static String? getBuildType() {
    return preferences.getString('build_type');
  }

  static setCurrentPath({required String path}) async {
    await preferences.setString('current_path', path);
  }

  static String? getTokenFirebase() {
    return preferences.getString('token_firebase');
  }

  static List<String>? getListAsyncData() {
    return preferences.getStringList('async_data');
  }

  static String? getAdminCode() {
    return preferences.getString('admin_code');
  }

  static String? getImei() {
    return preferences.getString('imei');
  }

  static String? getRefreshToken() {
    return preferences.getString('refresh_token');
  }

  static String? getEmailUser() {
    return preferences.getString('mail');
  }

  static setFirstCam({required bool isFirst}) async {
    await preferences.setBool('first_camera', isFirst);
  }

  static bool? getIsFirstCamera() {
    return preferences.getBool('first_camera');
  }

  static setFirstDownLoad({required bool isFirst}) async {
    await preferences.setBool('first_download', isFirst);
  }

  static bool? getIsFirstDownLoad() {
    return preferences.getBool('first_download');
  }

  static setTokenFirebase({required String token}) async {
    await preferences.setString('token_firebase', token);
  }

  static setListAsyncData({required List<String> elementAsync}) async {
    await preferences.setStringList('async_data', elementAsync);
  }

  static clearListAsyncData() async {
    await preferences.remove('async_data');
  }

  static setAdminCode({required String code}) async {
    await preferences.setString('admin_code', code);
  }

  static setMailUser({required String mail}) async {
    await preferences.setString('mail', mail);
  }

  static setRefreshToken({required String refreshToken}) async {
    await preferences.setString('refresh_token', refreshToken);
  }

  static clearPref() async {
    return await preferences.clear();
  }
}
