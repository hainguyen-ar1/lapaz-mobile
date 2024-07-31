part of 'reception_cubit.dart';

class ReceptionState extends Equatable {
  final bool showHistory;
  final List<ItemOrderCart> itemOrderCart;
  final int changeItemOrderCart;
  final List<OrderHistory> orders;
  final int orderChange;
  final int total;
  final bool showBoxSearch;
  final List<DataSearchPrduct> listSearch;
  final int listSearchChange;
  final PaymentResult paymentResult;
  final bool ableShowPaymentDialog;

  const ReceptionState({
    required this.showHistory,
    required this.itemOrderCart,
    required this.changeItemOrderCart,
    required this.orders,
    required this.orderChange,
    required this.total,
    required this.showBoxSearch,
    required this.listSearch,
    required this.listSearchChange,
    required this.paymentResult,
    required this.ableShowPaymentDialog,
  });

  @override
  List<Object> get props => [
        showHistory,
        itemOrderCart,
        changeItemOrderCart,
        orders,
        total,
        orderChange,
        showBoxSearch,
        listSearch,
        listSearchChange,
        paymentResult,
        ableShowPaymentDialog,
      ];

  ReceptionState copyWith({
    bool? showHistory,
    List<ItemOrderCart>? itemOrderCart,
    int? changeItemOrderCart,
    List<OrderHistory>? orders,
    int? orderChange,
    int? total,
    bool? showBoxSearch,
    List<DataSearchPrduct>? listSearch,
    int? listSearchChange,
    PaymentResult? paymentResult,
    bool? ableShowPaymentDialog,
  }) {
    return ReceptionState(
      showHistory: showHistory ?? this.showHistory,
      itemOrderCart: itemOrderCart ?? this.itemOrderCart,
      changeItemOrderCart: changeItemOrderCart ?? this.changeItemOrderCart,
      orders: orders ?? this.orders,
      orderChange: orderChange ?? this.orderChange,
      total: total ?? this.total,
      showBoxSearch: showBoxSearch ?? this.showBoxSearch,
      listSearch: listSearch ?? this.listSearch,
      listSearchChange: listSearchChange ?? this.listSearchChange,
      paymentResult: paymentResult ?? this.paymentResult,
      ableShowPaymentDialog:
          ableShowPaymentDialog ?? this.ableShowPaymentDialog,
    );
  }
}

class PaymentResult {
  final bool isSuccess;
  final String? message;
  final String? transactionId;

  PaymentResult({required this.isSuccess, this.message, this.transactionId});
}
