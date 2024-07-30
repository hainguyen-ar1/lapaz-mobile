import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/base/simp.res.dart';
import 'package:lapaz/data/model/base/wrap_response.dart';
import 'package:lapaz/data/model/order/category_lv3.res.dart';
import 'package:lapaz/data/model/order/history_order.res.dart';
import 'package:lapaz/data/model/order/list_order.create.dart';
import 'package:lapaz/data/model/order/search_product.res.dart';
import 'package:lapaz/data/repositories/order_repo.dart';
import 'package:lapaz/presentation/order/reception_cubit/item_order_cart.model.dart';
import 'package:rxdart/rxdart.dart';

part 'reception_state.dart';

class ReceptionCubit extends Cubit<ReceptionState> {
  final OrderReposisotry _orderReposisotry = OrderReposisotry();
  final TextEditingController textController = TextEditingController();
  final FocusNode focusNode = FocusNode();
  Timer? debounce;
  final platform = const MethodChannel('com.amco.square/channelSquare');
  BehaviorSubject<PaymentResult?> paymentResultStream =
      BehaviorSubject<PaymentResult?>();
  ReceptionCubit()
      : super(ReceptionState(
          showHistory: false,
          itemOrderCart: const [],
          changeItemOrderCart: 1,
          orders: const [],
          orderChange: 1,
          total: 0,
          showBoxSearch: false,
          listSearch: const [],
          listSearchChange: 1,
          paymentResult: PaymentResult(isSuccess: false),
        )) {
    getHistoryOrder();
    textController.addListener(() {
      // var value = textController.value.text;
      // print('---change text: $value');
      onSearchChanged();
    });
    focusNode.addListener(() {
      emit(state.copyWith(showBoxSearch: focusNode.hasFocus));
    });
    platform.setMethodCallHandler(_receiveFromMainActivity);
  }

  @override
  Future<void> close() {
    textController.dispose();
    focusNode.dispose();
    debounce?.cancel();
    return super.close();
  }

  Future<void> _receiveFromMainActivity(MethodCall call) async {
    switch (call.method) {
      case "onSuccess":
        String data = call.arguments;
        print('---data in flutter : $data');
        paymentResultStream.add(
            PaymentResult(isSuccess: true, message: data, transactionId: data));
        break;
      case "onError":
        String data = call.arguments;
        print('---error in flutter : $data');
        paymentResultStream.add(PaymentResult(isSuccess: false, message: data));
    }
  }

  onSearchChanged() {
    if (debounce?.isActive ?? false) debounce!.cancel();
    debounce = Timer(const Duration(milliseconds: 500), () {
      // Call your search function here
      // performSearch(_searchController.text);
      print('---search with ${textController.text}');
      search(keyword: textController.text);
    });
  }

  search({required String keyword}) async {
    var res = await _orderReposisotry.searchProduct(keyword: keyword);
    res.when(
      success: (success) {
        emit(state.copyWith(
            listSearch: success.data ?? [],
            listSearchChange: state.listSearchChange + 1));
      },
      error: (error) {},
    );
  }

  int get totalItemOrderCart {
    return state.itemOrderCart
        .fold(0, (previousValue, element) => previousValue + element.quantity);
  }

  int get totalPrice {
    return state.itemOrderCart.fold(
        0,
        (previousValue, element) =>
            previousValue + (element.item.price ?? 1) * element.quantity);
  }

  int get totalPaid => state.total;

  List<OrderCreate> get listCreate {
    return state.itemOrderCart
        .map((e) => OrderCreate(
              quantity: e.quantity,
              id: e.item.id ?? 0,
            ))
        .toList();
  }

  showHistory() {
    emit(state.copyWith(showHistory: true));
  }

  showReception() {
    emit(state.copyWith(showHistory: false));
  }

  addItemOrderCart({required ItemOrderCart newItem}) {
    var listItem = state.itemOrderCart;
    var newList = addItemToList(listItem: listItem, newItem: newItem);
    emit(state.copyWith(
        itemOrderCart: newList,
        changeItemOrderCart: state.changeItemOrderCart + 1));
  }

  List<ItemOrderCart> addItemToList(
      {required List<ItemOrderCart> listItem, required ItemOrderCart newItem}) {
    var newListEmit = List<ItemOrderCart>.from(listItem);
    var existingItem = newListEmit.firstWhere(
      (item) => item.item.id == newItem.item.id,
      orElse: () => ItemOrderCart(item: ItemCateLv3(id: -1), quantity: 0),
    );

    if (existingItem.item.id != -1) {
      existingItem.quantity += newItem.quantity;
      if (existingItem.quantity == 0) {
        newListEmit.remove(existingItem);
      }
    } else {
      newListEmit.add(newItem);
      return newListEmit;
    }

    return newListEmit;
  }

  createOrder({required Function(WrapResponse<SimpRes>) onRes}) async {
    var res = await _orderReposisotry.createOrder(listCreate: listCreate);
    res.when(
        success: (success) {
          clearCartAferCreateOrder();
          getHistoryOrder();
        },
        error: (error) {});
    onRes(res);
  }

  clearCartAferCreateOrder() {
    emit(state.copyWith(
        itemOrderCart: [], changeItemOrderCart: state.changeItemOrderCart + 1));
  }

  getHistoryOrder() async {
    var res = await _orderReposisotry.getHistoryOrder();
    res.when(
      success: (success) {
        emit(state.copyWith(
            orders: success.data?.orders ?? [],
            orderChange: state.orderChange + 1,
            total: success.data?.total ?? 0));
      },
      error: (error) {},
    );
  }

  searchByJan({
    required String jancode,
    required Function onSuccess,
    required Function onFailure,
  }) async {
    var res = await _orderReposisotry.searchByJan(janCode: jancode);
    res.when(
      success: (success) {
        if (success.data != null) {
          addItemOrderCart(
              newItem: ItemOrderCart(
                  item: success.data?.toItemCateLv3 ?? ItemCateLv3(),
                  quantity: 1));
          onSuccess();
        } else {
          onFailure();
        }
      },
      error: (error) {
        onFailure();
      },
    );
  }
}
