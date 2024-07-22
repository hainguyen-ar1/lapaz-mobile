import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/presentation/order/menu_cubit/menu_cubit.dart';
import 'package:lapaz/presentation/order/widget/menu/item_dishe.dart';

class CategoryProductLv3 extends StatelessWidget {
  const CategoryProductLv3({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 24, top: 24, right: 24),
        child: BlocBuilder<MenuCubit, MenuState>(
          buildWhen: (previous, current) =>
              previous.changeCate3 != current.changeCate3,
          builder: (context, state) {
            return GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 144 / 207,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 8,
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
