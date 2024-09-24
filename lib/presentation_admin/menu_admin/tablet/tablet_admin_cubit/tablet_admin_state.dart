part of 'tablet_admin_cubit.dart';

enum TabletAdminScreenShow { listTablet, chat, call }

class TabletAdminState extends Equatable {
  final TabletAdminScreenShow screenShow;
  final List<TabletItemAdmin> listTablet;
  final int roomVtuber;
  final int roomOrder;
  final int roomOperation;
  final int roomKitchen;
  final int tabletSelectedId;
  final int currentPageView;
  final bool loadListTabletDone;
  final int listTabletChange;
  final RoomTypeEnum roomType;
  final String roomNameCustomer;

  const TabletAdminState(
      {required this.screenShow,
      required this.roomVtuber,
      required this.roomOrder,
      required this.roomOperation,
      required this.roomKitchen,
      required this.tabletSelectedId,
      required this.currentPageView,
      required this.loadListTabletDone,
      required this.listTablet,
      required this.roomType,
      required this.roomNameCustomer,
      required this.listTabletChange});

  @override
  List<Object> get props => [
        screenShow,
        roomVtuber,
        roomOrder,
        roomOperation,
        roomKitchen,
        tabletSelectedId,
        currentPageView,
        loadListTabletDone,
        listTablet,
        roomType,
        roomNameCustomer,
        listTabletChange
      ];

  TabletAdminState copyWith(
          {TabletAdminScreenShow? screenShow,
          int? roomVtuber,
          int? roomOrder,
          int? roomOperation,
          int? roomKitchen,
          int? currentPageView,
          bool? loadListTabletDone,
          int? tabletSelectedId,
          int? listTabletChange,
          RoomTypeEnum? roomType,
          String? roomNameCustomer,
          List<TabletItemAdmin>? listTablet}) =>
      TabletAdminState(
          screenShow: screenShow ?? this.screenShow,
          roomVtuber: roomVtuber ?? this.roomVtuber,
          roomOrder: roomOrder ?? this.roomOrder,
          roomOperation: roomOperation ?? this.roomOperation,
          roomKitchen: roomKitchen ?? this.roomKitchen,
          tabletSelectedId: tabletSelectedId ?? this.tabletSelectedId,
          currentPageView: currentPageView ?? this.currentPageView,
          loadListTabletDone: loadListTabletDone ?? this.loadListTabletDone,
          listTabletChange: listTabletChange ?? this.listTabletChange,
          roomType: roomType ?? this.roomType,
          roomNameCustomer: roomNameCustomer ?? this.roomNameCustomer,
          listTablet: listTablet ?? this.listTablet);
}
