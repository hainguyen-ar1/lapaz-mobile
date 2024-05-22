import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lapaz/presentation/order/widget/menu/cate_test.dart';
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
        Expanded(
          child: Row(
            children: [
              SizedBox(
                // height: MediaQuery.of(context).size.height - 60,
                width: MediaQuery.of(context).size.width * 1 / 10,
                child: Column(
                  children: [
                    const CategoryLv1(),
                  ],
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height - 60,
                width: MediaQuery.of(context).size.width * 17 / 30,
                child: Column(
                  children: [
                    // CategoryLv2(),
                    Container(
                      height: 60,
                      width: double.infinity,
                      color: Colors.blue,
                      child: Row(
                        children: [
                          Expanded(
                            child: ListView(
                              // This next line does the trick.
                              scrollDirection: Axis.horizontal,
                              children: <Widget>[
                                Container(
                                  width: 160,
                                  color: Colors.red,
                                ),
                                Container(
                                  width: 160,
                                  color: Colors.blue,
                                ),
                                Container(
                                  width: 160,
                                  color: Colors.green,
                                ),
                                Container(
                                  width: 160,
                                  color: Colors.yellow,
                                ),
                                Container(
                                  width: 160,
                                  color: Colors.orange,
                                ),
                                Container(
                                  width: 160,
                                  color: Colors.red,
                                ),
                                Container(
                                  width: 160,
                                  color: Colors.blue,
                                ),
                                Container(
                                  width: 160,
                                  color: Colors.green,
                                ),
                                Container(
                                  width: 160,
                                  color: Colors.yellow,
                                ),
                                Container(
                                  width: 160,
                                  color: Colors.orange,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(child: const CateTest()),
                  ],
                ),
              ),
              // Container(
              //   height: MediaQuery.of(context).size.height - 60,
              //   width: MediaQuery.of(context).size.width * 17 / 30,
              //   padding: const EdgeInsets.only(left: 24, top: 24, right: 24),
              //   color: Colors.red,
              //   child: Expanded(
              //     child: Column(
              //       children: [
              //         SizedBox(
              //           height: 40,
              //           child: CategoryLv2(),
              //         ),
              //         SizedBox(
              //           height: 24,
              //         ),
              //         Expanded(
              //           child:
              //               // SingleChildScrollView(
              //               //     child: GridView.builder(
              //               //         gridDelegate:
              //               //             const SliverGridDelegateWithFixedCrossAxisCount(
              //               //                 crossAxisCount: 4),
              //               //         itemCount: 20,
              //               //         itemBuilder: (context, index) {
              //               //           return const ItemDishe(
              //               //               imageUrl:
              //               //                   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQROWhgGBQWWa55MuseMEvHYZLBEgZaX14cMh2EAe5tAQ&s",
              //               //               name: "スパイシービーフマゼメンスパイシービーフマゼメン",
              //               //               price: 200);
              //               //         }))
              //               SingleChildScrollView(
              //                   child: Expanded(
              //                       child: Container(
              //                           // height: double.infinity,
              //                           child: Text('data'))
              //                       // ListView.builder(itemBuilder: (context, index) {
              //                       //   return const ItemDishe(
              //                       //       imageUrl:
              //                       //           "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQROWhgGBQWWa55MuseMEvHYZLBEgZaX14cMh2EAe5tAQ&s",
              //                       //       name: "スパイシービーフマゼメンスパイシービーフマゼメン",
              //                       //       price: 200);
              //                       // }),
              //                       )),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
        )
      ],
    );
  }
}
