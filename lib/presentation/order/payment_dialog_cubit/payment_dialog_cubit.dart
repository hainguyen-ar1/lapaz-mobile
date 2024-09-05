import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/order_repo.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';

part 'payment_dialog_state.dart';

class PaymentDialogCubit extends Cubit<PaymentDialogState> {
  final Function(int) onPaymentReq;
  final Function() cancelPaymentReq;
  bool firstInit = true;
  final int currentUser;
  final ReceptionCubit receptionCubit;
  final OrderReposisotry _orderReposisotry = OrderReposisotry();
  PaymentDialogCubit({
    required this.onPaymentReq,
    required this.cancelPaymentReq,
    required this.receptionCubit,
    required this.currentUser,
  }) : super(const PaymentDialogState()) {
    initLastOrderAndReqPayment();
  }

  initLastOrderAndReqPayment() async {
    var user =
        await _orderReposisotry.getUserFirebase(userId: currentUser.toString());
    receptionCubit.copyWithOutside(
        lastOrder: user.lastOrderId,
        reqPayment: user.paymentRequest,
        orderProductChangeId: user.orderProductChangeId);
    // emit(state.copyWith(
    // lastOrder: user.lastOrderId, reqPayment: user.paymentRequest));

    _orderReposisotry
        .listenUserFirebase(userId: currentUser.toString())
        .listen((event) {
      print('---ReceptionCubit listenUserFirebase: ${event.paymentRequest}');

      if (firstInit) {
        firstInit = false;
      } else {
        if (!receptionCubit.state.showPaymentDialog &&
            event.paymentRequest != receptionCubit.state.reqPayment &&
            event.paymentRequest != null) {
          //show dialog payment
          onPaymentReq(receptionCubit.state.total);
          print('---show dialog payment');
          receptionCubit.copyWithOutside(
              showPaymentDialog: true, reqPayment: event.paymentRequest);
        }
        if (receptionCubit.state.showPaymentDialog &&
            (event.lastOrderId != receptionCubit.state.lastOrder ||
                event.orderProductChangeId !=
                    receptionCubit.state.orderProductChangeId)) {
          //close dialog payment
          cancelPaymentReq();
          print('---close dialog payment');
          receptionCubit.copyWithOutside(
              showPaymentDialog: false, lastOrder: event.lastOrderId);
        }
      }
    });
  }
}
