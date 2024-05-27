import 'package:flutter/material.dart';
import 'package:lapaz/presentation/order/widget/menu/menu_order.dart';
import 'package:lapaz/presentation/order/widget/reception/reception_order.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Row(
        children: [
          Container(
            height: double.infinity,
            width: MediaQuery.of(context).size.width * 2 / 3,
            color: Colors.white,
            child: const MenuOrder(),
          ),
          Container(
            height: double.infinity,
            width: MediaQuery.of(context).size.width / 3,
            color: Colors.white,
            child: const ReceptionOrder(),
          ),
        ],
      ),
    ));
  }
}
