part of 'reception_cubit.dart';

class ReceptionState extends Equatable {
  final bool showHistory;
  final List<ItemOrderCart> itemOrderCart;
  final int changeItemOrderCart;
  final List<OrderHistory> orders;
  final int orderChange;
  final int total;
  final bool showBoxSearch;

  const ReceptionState(
      {required this.showHistory,
      required this.itemOrderCart,
      required this.changeItemOrderCart,
      required this.orders,
      required this.orderChange,
      required this.total,
      required this.showBoxSearch});

  @override
  List<Object> get props => [
        showHistory,
        itemOrderCart,
        changeItemOrderCart,
        orders,
        total,
        orderChange,
        showBoxSearch
      ];

  ReceptionState copyWith(
      {bool? showHistory,
      List<ItemOrderCart>? itemOrderCart,
      int? changeItemOrderCart,
      List<OrderHistory>? orders,
      int? orderChange,
      int? total,
      bool? showBoxSearch}) {
    return ReceptionState(
        showHistory: showHistory ?? this.showHistory,
        itemOrderCart: itemOrderCart ?? this.itemOrderCart,
        changeItemOrderCart: changeItemOrderCart ?? this.changeItemOrderCart,
        orders: orders ?? this.orders,
        orderChange: orderChange ?? this.orderChange,
        total: total ?? this.total,
        showBoxSearch: showBoxSearch ?? this.showBoxSearch);
  }
}
