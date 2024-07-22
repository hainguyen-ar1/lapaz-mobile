part of 'reception_cubit.dart';

class ReceptionState extends Equatable {
  final bool showHistory;
  final List<ItemOrderCart> itemOrderCart;
  final int changeItemOrderCart;
  final List<OrderHistory> orders;
  final int orderChange;
  final int total;

  const ReceptionState(
      {required this.showHistory,
      required this.itemOrderCart,
      required this.changeItemOrderCart,
      required this.orders,
      required this.orderChange,
      required this.total});

  @override
  List<Object> get props => [
        showHistory,
        itemOrderCart,
        changeItemOrderCart,
        orders,
        total,
        orderChange
      ];

  ReceptionState copyWith(
      {bool? showHistory,
      List<ItemOrderCart>? itemOrderCart,
      int? changeItemOrderCart,
      List<OrderHistory>? orders,
      int? orderChange,
      int? total}) {
    return ReceptionState(
      showHistory: showHistory ?? this.showHistory,
      itemOrderCart: itemOrderCart ?? this.itemOrderCart,
      changeItemOrderCart: changeItemOrderCart ?? this.changeItemOrderCart,
      orders: orders ?? this.orders,
      orderChange: orderChange ?? this.orderChange,
      total: total ?? this.total,
    );
  }
}
