import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/data/model/login/response/get_user.res.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';

part 'authentication_state.dart';

class AuthenticationCubit extends Cubit<AuthenticationState> {
  final AuthenticationRepository authenticationRepository;
  final BuildContext contextForAuthen;

  late final StreamSubscription<UserData?> _userSubscription;
  AuthenticationCubit({
    required this.authenticationRepository,
    required this.contextForAuthen,
  }) : super(AuthenticationState(
            status: AuthenticationStatus.none, user: UserData())) {
    print('---auth-create constructor authen cubit');
    _userSubscription =
        authenticationRepository.userForAuthenStream.listen((user) {
      print('---auth-change user by stream $user');
      // contextForAuthen.push(MainRouterPath.routerLoginIdol);
      onTokenUserChanged(user);
    });
  }

  onTokenUserChanged(UserData? user) {
    if (user?.userType != null) {
      buildType = user?.userType ?? TypeUserLogin.talent;
    }

    print(
        '---on token set buildType: ${user?.userType ?? TypeUserLogin.talent}');
    emit(
      user != null
          ? AuthenticationState(
              status: AuthenticationStatus.authenticated, user: user)
          : AuthenticationState(
              status: AuthenticationStatus.unauthenticated, user: UserData()),
    );
  }

  onLogoutRequested() {
    unawaited(authenticationRepository.logOut());
  }

  @override
  Future<void> close() {
    _userSubscription.cancel();
    return super.close();
  }
}
