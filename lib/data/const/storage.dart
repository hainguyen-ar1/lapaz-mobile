import 'package:lapaz/data/const/shared_storage.dart';

void saveToken({required String token}) async {
  PrefUtil.setToken(token: token);
}

void saveUserLogin({required String userLogin}) async {
  PrefUtil.setUserLogin(userLogin: userLogin);
}

void saveBuildType({required String buildType}) async {
  PrefUtil.setBuildType(buildType: buildType);
}

String? getBuildType() {
  var ref = PrefUtil.getBuildType();
  return ref;
}

String? getToken() {
  var ref = PrefUtil.getToken();
  return ref;
}

String? getUserLogin() {
  var ref = PrefUtil.getUserLogin();
  return ref;
}

void removeToken() {
  PrefUtil.clearPref();
}

void saveCurrentPath({required String path}) async {
  await PrefUtil.setCurrentPath(path: path);
}

String? getCurrentPath() {
  var ref = PrefUtil.getCurrentPath();
  return ref;
}

void setSession(String sessionId) {
  PrefUtil.setValue('auth_token', sessionId);
}

void clearSession() {
  PrefUtil.setValue('auth_token', '');
}

void setPermanentCookie(String name, String value) {}

void deleteCookie(String name) {}
