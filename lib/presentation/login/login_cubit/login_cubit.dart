import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/data/model/login/response/get_user.res.dart';
import 'package:lapaz/data/model/login/response/login.res.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthenticationRepository authenticationRepository;
  LoginCubit({required this.authenticationRepository})
      : super(const LoginState(userName: '', password: '', validLogin: false));
  changeUserName(String userName) {
    emit(state.copyWith(
        userName: userName,
        validLogin: userName.isNotEmpty && state.password.isNotEmpty));
  }

  changePassword(String password) {
    emit(state.copyWith(
        password: password,
        validLogin: state.userName.isNotEmpty && password.isNotEmpty));
  }

  Future<WrapResponse<LoginResponse>> login() async {
    var res = await authenticationRepository.login(
        email: state.userName,
        password: state.password,
        type: TypeUserLogin.tablet);
    return res;
  }
}
