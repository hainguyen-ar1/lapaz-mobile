part of 'manager_idol_cubit.dart';

class ManagerIdolState extends Equatable {
  final IconLeftMenuIdolType menuSelected;
  final bool isShowOrder;
  final bool isShowChat;
  final int currentPageView;
  final int roomVtuber;
  final int roomOperation;
  final int roomOrder;
  const ManagerIdolState(
      {required this.menuSelected,
      required this.isShowOrder,
      required this.isShowChat,
      required this.roomVtuber,
      required this.roomOperation,
      required this.roomOrder,
      required this.currentPageView});

  @override
  List<Object> get props => [
        menuSelected,
        isShowOrder,
        isShowChat,
        currentPageView,
        roomVtuber,
        roomOperation,
        roomOrder,
      ];

  ManagerIdolState copyWith({
    IconLeftMenuIdolType? menuSelected,
    bool? isShowOrder,
    bool? isShowChat,
    int? currentPageView,
    int? roomVtuber,
    int? roomOperation,
    int? roomOrder,
  }) {
    return ManagerIdolState(
      menuSelected: menuSelected ?? this.menuSelected,
      isShowOrder: isShowOrder ?? this.isShowOrder,
      isShowChat: isShowChat ?? this.isShowChat,
      currentPageView: currentPageView ?? this.currentPageView,
      roomVtuber: roomVtuber ?? this.roomVtuber,
      roomOperation: roomOperation ?? this.roomOperation,
      roomOrder: roomOrder ?? this.roomOrder,
    );
  }
}
