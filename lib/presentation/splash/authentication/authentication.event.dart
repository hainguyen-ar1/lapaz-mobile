part of 'authentication.bloc.dart';

abstract class AuthenticationEvent {
  const AuthenticationEvent();
}

class AuthenticationLogoutRequested extends AuthenticationEvent {
  const AuthenticationLogoutRequested();
}

class _AuthenticationUserChanged extends AuthenticationEvent {
  const _AuthenticationUserChanged(this.user);

  final ProfileUser? user;
}

class _AuthenticationTokenUserChanged extends AuthenticationEvent {
  _AuthenticationTokenUserChanged(this.user);
  final ProfileUser? user;
}
