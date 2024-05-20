import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lapaz/presentation/order/widget/menu/category_lv1.dart';
import 'package:lapaz/presentation/order/widget/menu/category_lv2.dart';
import 'package:lapaz/presentation/order/widget/menu/header_menu.dart';
import 'package:lapaz/presentation/order/widget/menu/item_dishe.dart';

class MenuOrder extends StatelessWidget {
  const MenuOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const HeaderMenu(),
        Row(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height - 60,
              width: MediaQuery.of(context).size.width * 1 / 10,
              child: const CategoryLv1(),
            ),
            Container(
              height: MediaQuery.of(context).size.height - 60,
              width: MediaQuery.of(context).size.width * 17 / 30,
              padding: const EdgeInsets.only(left: 24, top: 24, right: 24),
              color: Colors.red,
              child: Column(
                children: [
                  SizedBox(
                    height: 40,
                    child: CategoryLv2(),
                  ),
                  SizedBox(
                    height: 24,
                  ),
                  Expanded(
                    child:
                        // SingleChildScrollView(
                        //     child: GridView.builder(
                        //         gridDelegate:
                        //             const SliverGridDelegateWithFixedCrossAxisCount(
                        //                 crossAxisCount: 4),
                        //         itemBuilder: (context, index) {
                        //           return const ItemDishe(
                        //               imageUrl:
                        //                   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQROWhgGBQWWa55MuseMEvHYZLBEgZaX14cMh2EAe5tAQ&s",
                        //               name: "スパイシービーフマゼメンスパイシービーフマゼメン",
                        //               price: 200);
                        //         })
                        Column(
                      children: [
                        ItemDishe(
                          imageUrl:
                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQROWhgGBQWWa55MuseMEvHYZLBEgZaX14cMh2EAe5tAQ&s',
                          name: 'スパイシービーフマゼメン スパイシービーフマゼメン',
                          price: 200,
                        ),
                        ItemDishe(
                          imageUrl:
                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQROWhgGBQWWa55MuseMEvHYZLBEgZaX14cMh2EAe5tAQ&s',
                          name: 'スパイシービーフマゼメン スパイシービーフマゼメン',
                          price: 200,
                        ),
                        ItemDishe(
                          imageUrl:
                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQROWhgGBQWWa55MuseMEvHYZLBEgZaX14cMh2EAe5tAQ&s',
                          name: 'スパイシービーフマゼメン スパイシービーフマゼメン',
                          price: 200,
                        ),
                        ItemDishe(
                          imageUrl:
                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQROWhgGBQWWa55MuseMEvHYZLBEgZaX14cMh2EAe5tAQ&s',
                          name: 'スパイシービーフマゼメン スパイシービーフマゼメン',
                          price: 200,
                        ),
                        ItemDishe(
                          imageUrl:
                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQROWhgGBQWWa55MuseMEvHYZLBEgZaX14cMh2EAe5tAQ&s',
                          name: 'スパイシービーフマゼメン スパイシービーフマゼメン',
                          price: 200,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        )
      ],
    );
  }
}
