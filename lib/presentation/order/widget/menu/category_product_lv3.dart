import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/data/model/order/category_lv3.res.dart';
import 'package:lapaz/presentation/order/menu_cubit/menu_cubit.dart';
import 'package:lapaz/presentation/order/widget/menu/item_dishe.dart';

class CategoryProductLv3 extends StatelessWidget {
  const CategoryProductLv3({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding:
            EdgeInsets.only(left: 24.width, top: 24.height, right: 24.width),
        child: BlocBuilder<MenuCubit, MenuState>(
          buildWhen: (previous, current) =>
              previous.changeCate3 != current.changeCate3,
          builder: (context, state) {
            return Wrap(
              spacing: 8.width, // Khoảng cách giữa các phần tử theo chiều ngang
              runSpacing: 16.height, // Khoảng cách giữa các hàng theo chiều dọc
              children: state.categoryLv3.map((item) {
                return SizedBox(
                  width: (MediaQuery.of(context).size.width * (17 / 30) -
                          72.width) /
                      4, // Chiều rộng của từng phần tử
                  // width: 144.width, // Chiều rộng của từng phần tử
                  height: 208.height, // Chiều cao của từng phần tử
                  child: ItemDishe(
                    dataItem: item,
                  ),
                );
              }).toList(),
            );
            // return GridView.builder(
            //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            //       crossAxisCount: 4,
            //       childAspectRatio:
            //           ((MediaQuery.of(context).size.width * 0.6 - 72) / 4) /
            //               208,
            //       mainAxisSpacing: 16.width,
            //       crossAxisSpacing: 8.height,
            //     ),
            //     itemCount: state.categoryLv3.length,
            //     // padding: const EdgeInsets.only(bottom: 24),
            //     itemBuilder: (context, index) {
            //       return ItemDishe(
            //         dataItem: state.categoryLv3[index],
            //       );
            //     });
          },
        ),
      ),
    );
  }
}
