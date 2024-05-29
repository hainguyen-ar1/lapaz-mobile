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
