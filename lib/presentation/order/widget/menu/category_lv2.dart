import 'package:flutter/material.dart';
import 'package:lapaz/presentation/order/widget/menu/item_category2.dart';

class CategoryLv2 extends StatelessWidget {
  const CategoryLv2({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        // shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: 20,
        itemBuilder: (context, index) {
          return ItemCategory2(isSeleted: true, name: "チキン");
        },
      ),
    );
  }
}
