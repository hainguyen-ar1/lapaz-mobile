// ignore: avoid_web_libraries_in_flutter
import 'dart:html';

void saveToken({required String token}) {
  window.localStorage['auth_token'] = token;
}

String? getToken() {
  return window.localStorage['auth_token'];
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
