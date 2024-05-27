import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/login/response.user.model.dart';
import 'package:lapaz/data/model/login/user.model.dart';
import 'package:lapaz/data/services/user_services.dart';
import 'package:rxdart/rxdart.dart';

class UserRepository {
  final ServiceUser _serviceUser = ServiceUser();
  UserModel? _user;

  final _userChange = BehaviorSubject<UserModel?>();

  UserModel? getUser() {
    if (_user != null) return _user;
    return null;
  }

  signUp(Map<String, dynamic> map) {}

  Future<WrapResponse<UserModel>> logInWithEmailAndPassword(
      String email, String password) async {
    return _serviceUser.logInWithEmailAndPassword(email, password);
  }

  Stream<UserModel?> get user {
    return _userChange.stream;
  }

  void updateUser(user) {
    _user = user;
    _userChange.add(user);
  }

  Future<WrapResponse<UserModel>> logInWithToken(String token) async {
    return await _serviceUser.getUserModel(token);
  }
}
