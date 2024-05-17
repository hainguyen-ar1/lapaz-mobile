// import 'package:aco_call_app/constants/form_input/password.dart';
import 'package:lapaz/data/const/shared_storage.dart';
import 'package:lapaz/data/model/base_service_model/enum_base.dart';
import 'package:lapaz/data/model/base_service_model/get_status_res.dart';
import 'package:lapaz/data/model/login/login.res.dart';
import 'package:lapaz/data/model/login/profile_user.res.dart';
import 'package:lapaz/data/model/login/response.user.model.dart';
import 'package:lapaz/data/model/login/user.model.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/data/services/user_services.dart';
import 'package:rxdart/rxdart.dart';

// class AuthenticationRepository {
//   final ServiceUser _serviceUser = ServiceUser();

//   AuthenticationRepository({
//     UserRepository? userRepository,
//   }) : _userRepository = userRepository ?? UserRepository();

//   final UserRepository _userRepository;
//   final userForAuthen = BehaviorSubject<ProfileUser?>();
//   bool isRegister = false;
//   String? tokenFirebase;
//   Stream<ProfileUser?> get userForAuthenStream {
//     return userForAuthen.stream;
//   }

//   Stream<UserModel?> get user {
//     return _userRepository.user;
//   }

//   UserModel? get currentUser {
//     return _userRepository.getUser();
//   }

//   UserModel updateUer(UserModel userModel) {
//     _userRepository.updateUser(userModel);
//     return userModel;
//   }

//   Future<LoginResponse> login(
//       {required String email, required String password}) async {
//     try {
//       var res = await _serviceUser.login(email: email, password: password);
//       return res;
//     } catch (e) {
//       rethrow;
//     }
//   }
// }

class AuthenticationRepository {
  final ServiceUser _serviceUser = ServiceUser();

  AuthenticationRepository({
    UserRepository? userRepository,
  }) : _userRepository = userRepository ?? UserRepository();

  final UserRepository _userRepository;
  final userForAuthen = BehaviorSubject<ProfileUser?>();
  bool isRegister = false;
  String? tokenFirebase;
  Stream<ProfileUser?> get userForAuthenStream {
    return userForAuthen.stream;
  }

  Stream<UserModel?> get user {
    return _userRepository.user;
  }

  UserModel? get currentUser {
    return _userRepository.getUser();
  }

  UserModel updateUer(UserModel userModel) {
    _userRepository.updateUser(userModel);
    return userModel;
  }

  Future<LoginResponse> login(
      {required String email, required String password}) async {
    try {
      var res = await _serviceUser.login(email: email, password: password);
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseModel<UserModel>> logInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    var user = await _userRepository.logInWithEmailAndPassword(email, password);
    if (user.response != null) {
      // userForAuthenChange.add(user.response);
      // await _userRepository.sendTokenFirebase(gettTokenFirebase() ?? "");
      _userRepository.updateUser(user.response);
      return user;
    } else {
      return user;
    }
  }

  Future<void> logOut() async {
    requestEmptyTokenUser();
  }

  Future<void> logInWithToken() async {
    print('---call logInWithToken');
    var user = ProfileUser(
        status: 'success',
        message: 'nothing',
        data: DataProfile(
            user_id: 1, user: const UserModel(id: 1, nickName: 'hai')));
    // var user = await _serviceUser.getMyProfile();
    if (getStatusRes(status: user.status) == StatusRes.success &&
        user.data?.user != null) {
      userForAuthen.add(user);
      updateUer(user.data!.user!);
    } else {
      userForAuthen.add(null);
    }
  }

  // Future<UserModel?> getProfile() async {
  //   var user = await _serviceUser.getMyProfile();
  //   return user.data?.user;
  // }

  void requestEmptyTokenUser() {
    PrefUtil.clearPref();
    userForAuthen.add(null);
  }

  // Future<bool> register({
  //   required String email,
  //   required String name,
  //   required List<String> hobbies,
  //   required List<String> favoritedMangas,
  //   required List<String> favoritedFoods,
  //   required List<String> favoritedCharacteristics,
  // }) async {
  //   try {
  //     await _serviceUser.register(
  //       email: email,
  //       name: name,
  //       hobbies: hobbies,
  //       favoritedMangas: favoritedMangas,
  //       favoritedFoods: favoritedFoods,
  //       favoritedCharacteristics: favoritedCharacteristics,
  //     );

  //     return true;
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  void updateUserFromTutorial() {
    final user = _userRepository.getUser();
    // userForAuthenChange.add(user);
  }

  //Forgot password

  String? gettTokenFirebase() {
    if (tokenFirebase != null) return tokenFirebase;
    return null;
  }

  void updateTokenFirebase(String? token) {
    tokenFirebase = token;
  }
}
