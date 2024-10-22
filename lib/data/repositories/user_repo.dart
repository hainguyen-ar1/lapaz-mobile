import 'package:lapaz/data/model/base/simp.res.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/login/response/get_user.res.dart';
import 'package:lapaz/data/services/user_services.dart';
import 'package:rxdart/rxdart.dart';

class UserRepository {
  final ServiceUser _serviceUser = ServiceUser();
  UserData? _user;

  final _userChange = BehaviorSubject<UserData?>();

  UserData? getUser() {
    if (_user != null) return _user;
    return null;
  }

  dontDistribute() async {
    await _serviceUser.dontDistribute();
  }

  callHadGuest() async {
    await _serviceUser.callHadGuest();
  }

  signUp(Map<String, dynamic> map) {}

  Stream<UserData?> get user {
    return _userChange.stream;
  }

  void updateUser(user) {
    _user = user;
    _userChange.add(user);
  }
}
