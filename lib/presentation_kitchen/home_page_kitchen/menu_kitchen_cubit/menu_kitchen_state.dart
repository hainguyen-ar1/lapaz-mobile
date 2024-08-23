part of 'menu_kitchen_cubit.dart';

class MenuKitchenState extends Equatable {
  final IconLeftMenuKitchenType typeSelected;
  final int currentPageview;
  final int tableSelected;
  final int tableSelectedKitchen;
  final List<TabletItemAdmin> listTableOperation;
  final int listOperationChange;
  final Map<int, int> tableMapRoom;
  final List<TabletItemAdmin> listTableKitchen;
  final int listKitchenChange;
  final Map<int, int> tableMapRoomKitchen;

  const MenuKitchenState(
      {required this.typeSelected,
      required this.currentPageview,
      required this.listTableOperation,
      required this.tableMapRoom,
      required this.tableSelected,
      required this.tableSelectedKitchen,
      required this.listTableKitchen,
      required this.tableMapRoomKitchen,
      required this.listOperationChange,
      required this.listKitchenChange});

  @override
  List<Object> get props => [
        typeSelected,
        currentPageview,
        tableSelected,
        tableSelectedKitchen,
        listTableOperation,
        tableMapRoom,
        listTableKitchen,
        tableMapRoomKitchen,
        listOperationChange,
        listKitchenChange,
      ];
  MenuKitchenState copyWith({
    IconLeftMenuKitchenType? typeSelected,
    int? currentPageview,
    int? tableSelected,
    int? tableSelectedKitchen,
    List<TabletItemAdmin>? listTableOperation,
    List<TabletItemAdmin>? listTableKitchen,
    Map<int, int>? tableMapRoom,
    Map<int, int>? tableMapRoomKitchen,
    int? listOperationChange,
    int? listKitchenChange,
  }) {
    return MenuKitchenState(
      typeSelected: typeSelected ?? this.typeSelected,
      currentPageview: currentPageview ?? this.currentPageview,
      tableSelected: tableSelected ?? this.tableSelected,
      tableSelectedKitchen: tableSelectedKitchen ?? this.tableSelectedKitchen,
      listTableOperation: listTableOperation ?? this.listTableOperation,
      tableMapRoom: tableMapRoom ?? this.tableMapRoom,
      listTableKitchen: listTableKitchen ?? this.listTableKitchen,
      tableMapRoomKitchen: tableMapRoomKitchen ?? this.tableMapRoomKitchen,
      listOperationChange: listOperationChange ?? this.listOperationChange,
      listKitchenChange: listKitchenChange ?? this.listKitchenChange,
    );
  }
}
