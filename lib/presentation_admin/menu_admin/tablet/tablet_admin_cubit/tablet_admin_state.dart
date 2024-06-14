part of 'tablet_admin_cubit.dart';

enum TabletAdminScreenShow { listTablet, chat, call }

class TabletAdminState extends Equatable {
  final TabletAdminScreenShow screenShow;
  final int roomVtuber;
  final int roomOrder;
  final int roomOperation;
  final int roomKitchen;

  const TabletAdminState({
    required this.screenShow,
    required this.roomVtuber,
    required this.roomOrder,
    required this.roomOperation,
    required this.roomKitchen,
  });

  @override
  List<Object> get props =>
      [screenShow, roomVtuber, roomOrder, roomOperation, roomKitchen];

  TabletAdminState copyWith({
    TabletAdminScreenShow? screenShow,
    int? roomVtuber,
    int? roomOrder,
    int? roomOperation,
    int? roomKitchen,
  }) =>
      TabletAdminState(
        screenShow: screenShow ?? this.screenShow,
        roomVtuber: roomVtuber ?? this.roomVtuber,
        roomOrder: roomOrder ?? this.roomOrder,
        roomOperation: roomOperation ?? this.roomOperation,
        roomKitchen: roomKitchen ?? this.roomKitchen,
      );
}
