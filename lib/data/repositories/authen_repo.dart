// import 'package:aco_call_app/constants/form_input/password.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/data/const/shared_storage.dart';
import 'package:lapaz/data/const/storage.dart'
    if (dart.library.html) 'package:lapaz/data/const/web_storage.dart'
    if (dart.library.io) 'package:lapaz/data/const/storage.dart' as storage;
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/data/model/login/response/get_user.res.dart';
import 'package:lapaz/data/model/login/response/login.res.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/data/services/user_services.dart';
import 'package:rxdart/rxdart.dart';

class AuthenticationRepository {
  final ServiceUser _serviceUser = ServiceUser();

  AuthenticationRepository({
    required UserRepository userRepository,
  }) : _userRepository = userRepository;

  final UserRepository _userRepository;
  final userForAuthen = BehaviorSubject<UserData?>();
  bool isRegister = false;
  String? tokenFirebase;
  Stream<UserData?> get userForAuthenStream {
    return userForAuthen.stream;
  }

  Stream<UserData?> get user {
    return _userRepository.user;
  }

  UserData? get currentUser {
    return _userRepository.getUser();
  }

  UserData updateUer(UserData userModel) {
    _userRepository.updateUser(userModel);
    return userModel;
  }

  Future<WrapResponse<LoginResponse>> login(
      {required String email,
      required String password,
      required TypeUserLogin type}) async {
    try {
      var res = await _serviceUser.login(
          email: email, password: password, type: type);
      if (res.statusResponse.status == StatusRes.success.text) {
        if (buildType == TypeUserLogin.tablet) {
          PrefUtil.setToken(token: res.response.token ?? '');
        } else {
          storage.saveToken(token: res.response.token ?? '');
          storage.setSession(res.response.token ?? '');
        }
        logInWithToken();
      }
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logOut() async {
    requestEmptyTokenUser();
  }

  Future<void> logInWithToken() async {
    // userForAuthen.add(UserData());
    // updateUer(UserData());
    var token = storage.getToken();
    storage.setSession(token ?? '');
    storage.setPermanentCookie('auth_token', token ?? '');
    print('---call logInWithToken $token');
    var res = await _serviceUser.getUserModel();
    res.when(
      success: (success) {
        storage.saveUserLogin(userLogin: success.data!.loginId ?? '');
        if (success.data?.userType != null) {
          buildType = success.data!.userType!;
        }
      },
      error: (error) {},
    );
    if (res.statusResponse.status == StatusRes.success.text) {
      userForAuthen.add(res.response.data);
      updateUer(res.response.data!);
    } else {
      userForAuthen.add(null);
    }
  }

  Future<UserData> getUserData() async {
    var res = await _serviceUser.getUserModel();
    res.when(
      success: (success) {
        return success.data!;
      },
      error: (error) {
        return UserData();
      },
    );
    return res.response.data ?? UserData();
  }

  void requestEmptyTokenUser() {
    storage.removeToken();
    storage.clearSession();
    storage.deleteCookie('auth_token');

    userForAuthen.add(null);
  }

  String? gettTokenFirebase() {
    if (tokenFirebase != null) return tokenFirebase;
    return null;
  }

  void updateTokenFirebase(String? token) {
    tokenFirebase = token;
  }

  callHadGuest() async {
    await _serviceUser.callHadGuest();
  }

  callStaff() async {
    await _serviceUser.callStaff();
  }
}
