part of 'authentication_cubit.dart';

enum AuthenticationStatus { authenticated, unauthenticated, none }

class AuthenticationState extends Equatable {
  final AuthenticationStatus status;
  final UserData user;
  const AuthenticationState({required this.status, required this.user});

  @override
  List<Object> get props => [status, user];

  AuthenticationState copyWith({
    AuthenticationStatus? status,
    UserData? user,
  }) {
    return AuthenticationState(
      status: status ?? this.status,
      user: user ?? this.user,
    );
  }
}
