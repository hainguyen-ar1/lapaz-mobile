import 'package:flutter/material.dart';
import 'package:lapaz/presentation/order/widget/menu/menu_order.dart';
import 'package:lapaz/presentation/order/widget/reception/reception_order.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Row(
      children: [
        Expanded(
          flex: 2,
          child: Container(
            height: double.infinity,
            color: Colors.white,
            child: const MenuOrder(),
          ),
        ),
        Expanded(
          flex: 1,
          child: Container(
            height: double.infinity,
            color: Colors.white,
            child: const ReceptionOrder(),
          ),
        ),
      ],
    ));
  }
}
