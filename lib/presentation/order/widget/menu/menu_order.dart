import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/order/widget/menu/box_search.dart';
import 'package:lapaz/presentation/order/widget/menu/category_lv1.dart';
import 'package:lapaz/presentation/order/widget/menu/category_lv2.dart';
import 'package:lapaz/presentation/order/widget/menu/category_product_lv3.dart';
import 'package:lapaz/presentation/order/widget/menu/header_menu.dart';

class MenuOrder extends StatelessWidget {
  const MenuOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Column(
        children: [
          const HeaderMenu(),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  // height: MediaQuery.of(context).size.height - 60,
                  width: MediaQuery.of(context).size.width * 1 / 10,
                  child: const CategoryLv1(),
                ),
                SizedBox(
                  height: 684.height,
                  width: MediaQuery.of(context).size.width * 17 / 30,
                  child: const Column(
                    children: [
                      CategoryLv2(),
                      CategoryProductLv3(),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      BlocBuilder<ReceptionCubit, ReceptionState>(
        buildWhen: (previous, current) =>
            previous.showBoxSearch != current.showBoxSearch,
        builder: (context, state) {
          return state.showBoxSearch ? const BoxSearch() : const SizedBox();
        },
      ),
    ]);
  }
}
