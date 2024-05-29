import 'package:lapaz/data/const/shared_storage.dart';

void saveToken({required String token}) async {
  PrefUtil.setToken(token: token);
}

String? getToken() {
  var ref = PrefUtil.getToken();
  return ref;
}

void removeToken() {
  PrefUtil.clearPref();
}
