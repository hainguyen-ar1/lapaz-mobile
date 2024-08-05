import 'package:equatable/equatable.dart';

class ManagerOperationCubitState extends Equatable {
  final int countUnread;
  final String nameUser;
  const ManagerOperationCubitState({
    required this.countUnread,
    required this.nameUser,
  });

  @override
  List<Object> get props => [countUnread, nameUser];

  ManagerOperationCubitState copyWith({int? countUnread, String? nameUser}) {
    return ManagerOperationCubitState(
      countUnread: countUnread ?? this.countUnread,
      nameUser: nameUser ?? this.nameUser,
    );
  }
}
