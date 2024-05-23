part of 'login_cubit.dart';

class LoginState extends Equatable {
  final String userName;
  final String password;
  final bool validLogin;
  const LoginState(
      {required this.userName,
      required this.password,
      required this.validLogin});

  @override
  List<Object> get props => [userName, password, validLogin];

  LoginState copyWith({String? userName, String? password, bool? validLogin}) {
    return LoginState(
        userName: userName ?? this.userName,
        password: password ?? this.password,
        validLogin: validLogin ?? this.validLogin);
  }
}
