import 'package:equatable/equatable.dart';

class ManagerKitchenCubitState extends Equatable {
  final int countUnread;
  final String nameUser;
  const ManagerKitchenCubitState({
    required this.countUnread,
    required this.nameUser,
  });

  @override
  List<Object> get props => [countUnread, nameUser];

  ManagerKitchenCubitState copyWith({int? countUnread, String? nameUser}) {
    return ManagerKitchenCubitState(
      countUnread: countUnread ?? this.countUnread,
      nameUser: nameUser ?? this.nameUser,
    );
  }
}
