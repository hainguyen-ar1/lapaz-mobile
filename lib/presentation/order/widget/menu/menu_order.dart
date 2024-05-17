import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lapaz/presentation/order/widget/menu/header_menu.dart';

class MenuOrder extends StatelessWidget {
  const MenuOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HeaderMenu(),
        Expanded(
          child: Text('menu order'),
        ),
      ],
    );
  }
}
