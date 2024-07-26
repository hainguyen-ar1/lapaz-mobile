import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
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
            return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio:
                      ((MediaQuery.of(context).size.width * 0.6 - 72) / 4) /
                          208,
                  mainAxisSpacing: 16.width,
                  crossAxisSpacing: 8.height,
                ),
                itemCount: state.categoryLv3.length,
                // padding: const EdgeInsets.only(bottom: 24),
                itemBuilder: (context, index) {
                  return ItemDishe(
                    dataItem: state.categoryLv3[index],
                  );
                });
          },
        ),
      ),
    );
  }
}
