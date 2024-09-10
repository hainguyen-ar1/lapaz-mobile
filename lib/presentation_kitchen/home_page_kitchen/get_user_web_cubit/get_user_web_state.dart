part of 'get_user_web_cubit.dart';

class GetUserWebState extends Equatable {
  final GetUserResponse userResponse;
  final int userId;
  const GetUserWebState({required this.userResponse, required this.userId});

  @override
  List<Object> get props => [userResponse, userId];

  GetUserWebState copyWith({
    GetUserResponse? userResponse,
    int? userId,
  }) {
    return GetUserWebState(
      userResponse: userResponse ?? this.userResponse,
      userId: userId ?? this.userId,
    );
  }
}
