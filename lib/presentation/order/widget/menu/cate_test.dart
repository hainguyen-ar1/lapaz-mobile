import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lapaz/presentation/order/widget/menu/item_dishe.dart';

class CateTest extends StatelessWidget {
  const CateTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 24, top: 24, right: 24),
        child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3),
            itemCount: 20,
            // padding: const EdgeInsets.only(bottom: 24),
            itemBuilder: (context, index) {
              return ItemDishe(
                  imageUrl:
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcScjX_z4MYxOMQyAIepzP1vepGI4svWu9Zdrz2rfd4G7c88Pdn4rNCdzD0CIj-HH9VbmBk&usqp=CAU",
                  name: "スパイシービーフマゼメン",
                  price: 200);
            }),
      ),
    );
  }
}
