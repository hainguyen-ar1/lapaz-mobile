part of 'reception_cubit.dart';

class ReceptionState extends Equatable {
  final ReceptionStatus status;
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
  final bool showPaymentDialog;
  final int lastOrder;
  final int reqPayment;
  final int orderProductChangeId;

  const ReceptionState({
    required this.status,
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
    required this.showPaymentDialog,
    required this.lastOrder,
    required this.reqPayment,
    required this.orderProductChangeId,
  });

  @override
  List<Object> get props => [
        status,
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
        showPaymentDialog,
        lastOrder,
        reqPayment,
        orderProductChangeId
      ];

  ReceptionState copyWith(
      {ReceptionStatus? status,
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
      bool? showPaymentDialog,
      int? lastOrder,
      int? reqPayment,
      int? orderProductChangeId}) {
    return ReceptionState(
        status: status ?? this.status,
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
        showPaymentDialog: showPaymentDialog ?? this.showPaymentDialog,
        lastOrder: lastOrder ?? this.lastOrder,
        reqPayment: reqPayment ?? this.reqPayment,
        orderProductChangeId:
            orderProductChangeId ?? this.orderProductChangeId);
  }
}

class PaymentResult {
  final bool isSuccess;
  final String? message;
  final String? transactionId;

  PaymentResult({required this.isSuccess, this.message, this.transactionId});
}

enum ReceptionStatus { initial, loading, success, error }
