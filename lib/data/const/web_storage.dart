// ignore: avoid_web_libraries_in_flutter
import 'dart:html';

void saveToken({required String token}) {
  window.localStorage['auth_token'] = token;
}

void saveUserLogin({required String userLogin}) {
  window.localStorage['user_login'] = userLogin;
}

void saveBuildType({required String buildType}) {
  window.localStorage['build_type'] = buildType;
}

String? getBuildType() {
  return window.localStorage['build_type'];
}

String? getToken() {
  return window.localStorage['auth_token'];
}

String? getUserLogin() {
  return window.localStorage['user_login'];
}

void removeToken() {
  window.localStorage.remove('auth_token');
}

void saveCurrentPath({required String path}) {
  window.localStorage['current_path'] = path;
}

String? getCurrentPath() {
  return window.localStorage['current_path'];
}

void setSession(String sessionId) {
  window.sessionStorage['auth_token'] = sessionId;
}

void clearSession() {
  window.sessionStorage.remove('auth_token');
}

void setPermanentCookie(String name, String value) {
  final expires = DateTime(9999, 12, 31).toUtc().toString();
  final cookie = '$name=$value; expires=$expires; path=/';
  document.cookie = cookie;
}

void deleteCookie(String name) {
  final expires = DateTime.now().subtract(Duration(days: 1)).toUtc().toString();
  final cookie = '$name=; expires=$expires; path=/';
  document.cookie = cookie;
}
