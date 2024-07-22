import 'package:flutter/material.dart';
import 'package:lapaz/presentation/order/widget/menu/category_lv1.dart';
import 'package:lapaz/presentation/order/widget/menu/category_lv2.dart';
import 'package:lapaz/presentation/order/widget/menu/category_product_lv3.dart';
import 'package:lapaz/presentation/order/widget/menu/header_menu.dart';

class MenuOrder extends StatelessWidget {
  const MenuOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const HeaderMenu(),
        Expanded(
          child: Row(
            children: [
              SizedBox(
                // height: MediaQuery.of(context).size.height - 60,
                width: MediaQuery.of(context).size.width * 1 / 10,
                child: const Column(
                  children: [
                    CategoryLv1(),
                  ],
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height - 60,
                width: MediaQuery.of(context).size.width * 17 / 30,
                child: const Column(
                  children: [
                    CategoryLv2(),
                    Expanded(child: CategoryProductLv3()),
                  ],
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
