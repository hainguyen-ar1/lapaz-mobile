import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/data/model/login/response/get_user.res.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';

part 'authentication.event.dart';
part 'authentication.state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthenticationRepository authenticationRepository;

  late final StreamSubscription<UserData?> _userSubscription;

  AuthenticationBloc({required this.authenticationRepository})
      : super(const AuthenticationState.none()) {
    on<_AuthenticationTokenUserChanged>(_onTokenUserChanged);
    on<AuthenticationLogoutRequested>(_onLogoutRequested);
    _userSubscription = authenticationRepository.userForAuthenStream
        .listen((user) => add(_AuthenticationTokenUserChanged(user)));
  }

  void _onTokenUserChanged(_AuthenticationTokenUserChanged event,
      Emitter<AuthenticationState> emit) {
    // buildType = event.user?.userType ?? TypeUserLogin.talent;
    emit(
      event.user != null
          ? AuthenticationState.authenticated(event.user!)
          : const AuthenticationState.unauthenticated(),
    );
  }

  void _onLogoutRequested(
      AuthenticationLogoutRequested event, Emitter<AuthenticationState> emit) {
    unawaited(authenticationRepository.logOut());
  }

  @override
  Future<void> close() {
    _userSubscription.cancel();
    _userSubscription.cancel();
    return super.close();
  }
}
