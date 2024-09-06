import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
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
              previous.changeCate3 != current.changeCate3 ||
              previous.changeCate1 != current.changeCate1,
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () => _onRefresh(context: context, state: state),
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: 0,
                    maxHeight: MediaQuery.of(context)
                        .size
                        .height, // Giới hạn chiều cao
                  ),
                  child: Wrap(
                    spacing: 8
                        .width, // Khoảng cách giữa các phần tử theo chiều ngang
                    runSpacing:
                        16.height, // Khoảng cách giữa các hàng theo chiều dọc
                    children: state.categoryLv3.map((item) {
                      return SizedBox(
                        width: (MediaQuery.of(context).size.width * (17 / 30) -
                                72.width) /
                            4, // Chiều rộng của từng phần tử
                        height: 208.height, // Chiều cao của từng phần tử
                        child: ItemDishe(
                          dataItem: item,
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _onRefresh(
      {required BuildContext context, required MenuState state}) async {
    context.showLoadingDialog(
      callback: (dContext) {
        context.read<MenuCubit>().selectItemCategory1(
            idItemCategory1: state.categoryLv1[state.currentIndexLv1].id ?? 0,
            onDone: () {
              dContext.pop();
            });
      },
    );
  }
}
