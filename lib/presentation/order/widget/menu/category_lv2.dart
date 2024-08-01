import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/order/menu_cubit/menu_cubit.dart';

class CategoryLv2 extends StatelessWidget {
  const CategoryLv2({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 24.width, top: 24.height, right: 24.width),
      child: SizedBox(
        height: 40.height,
        width: double.infinity,
        child: Row(
          children: [
            Expanded(
                child: BlocBuilder<MenuCubit, MenuState>(
              buildWhen: (previous, current) =>
                  previous.changeCate2 != current.changeCate2 ||
                  previous.idCate2selected != current.idCate2selected,
              builder: (context, state) {
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.categoryLv2.length,
                  itemBuilder: (context, index) {
                    return Wrap(
                      children: [
                        WrapDisableMultiClick(
                          onTap: () {
                            context.showLoadingDialog(callback: (dContext) {
                              context.read<MenuCubit>().selectItemCategory2(
                                    idItemCategory2:
                                        state.categoryLv2[index].id ?? 0,
                                    onDone: () => dContext.pop(),
                                  );
                            });
                          },
                          child: ItemCategory2(
                              isSelected: state.categoryLv2[index].id ==
                                  state.idCate2selected,
                              name: state.categoryLv2[index].name ?? ''),
                        ),
                        SizedBox(
                          width: 8.width,
                        )
                      ],
                    );
                  },
                );
              },
            )),
          ],
        ),
      ),
    );
  }
}

class ItemCategory2 extends StatelessWidget {
  final String name;
  final bool isSelected;
  const ItemCategory2(
      {super.key, required this.isSelected, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.height,
      alignment: Alignment.center,
      padding: EdgeInsets.fromLTRB(16.width, 0, 16.width, 0),
      decoration: BoxDecoration(
        color: isSelected ? MyColor.secondary700 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? MyColor.secondary700 : MyColor.neutral200,
        ),
      ),
      child: Text(
        name,
        style: MyTextStyle.weight500With(size: 14.height, lineHeight: 18.height)
            .copyWith(color: isSelected ? Colors.white : MyColor.neutral500),
      ),
    );
  }
}
