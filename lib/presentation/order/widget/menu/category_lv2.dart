import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/order/menu_cubit/menu_cubit.dart';

class CategoryLv2 extends StatelessWidget {
  const CategoryLv2({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, top: 24, right: 24),
      child: SizedBox(
        height: 40,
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
                            context.read<MenuCubit>().selectItemCategory2(
                                  idItemCategory2:
                                      state.categoryLv2[index].id ?? 0,
                                );
                          },
                          child: ItemCategory2(
                              isSelected: state.categoryLv2[index].id ==
                                  state.idCate2selected,
                              name: state.categoryLv2[index].name ?? ''),
                        ),
                        const SizedBox(
                          width: 8,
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
      height: 40,
      alignment: Alignment.center,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      decoration: BoxDecoration(
        color: isSelected ? MyColor.secondary700 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? MyColor.secondary700 : MyColor.neutral200,
        ),
      ),
      child: Text(
        name,
        style: MyTextStyle.weight500With(size: 14, lineHeight: 18)
            .copyWith(color: isSelected ? Colors.white : MyColor.neutral500),
      ),
    );
  }
}
