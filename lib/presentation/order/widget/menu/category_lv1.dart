import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/order/menu_cubit/menu_cubit.dart';

class CategoryLv1 extends StatelessWidget {
  const CategoryLv1({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuCubit, MenuState>(
      buildWhen: (previous, current) =>
          previous.changeCate1 != current.changeCate1,
      builder: (context, state) {
        return Container(
          decoration: const BoxDecoration(
            color: MyColor.neutral100,
          ),
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: state.categoryLv1.length,
            scrollDirection: Axis.vertical,
            itemBuilder: (context, index) {
              return WrapDisableMultiClick(
                onTap: () {
                  context.showLoadingDialog(
                    callback: (dContext) {
                      context.read<MenuCubit>().selectItemCategory1(
                          idItemCategory1: state.categoryLv1[index].id ?? 0,
                          onDone: () {
                            dContext.pop();
                          });
                    },
                  );
                },
                child: BlocBuilder<MenuCubit, MenuState>(
                  buildWhen: (previous, current) =>
                      previous.idCate1selected != current.idCate1selected,
                  builder: (context, state) {
                    return Container(
                      decoration: BoxDecoration(
                        color: (state.categoryLv1[index].id ?? 0) ==
                                (state.idCate1selected)
                            ? MyColor.secondary700
                            : MyColor.secondary500,
                        border: const Border(
                          bottom: BorderSide(color: MyColor.neutral100),
                        ),
                      ),
                      height: 67.height,
                      alignment: Alignment.center,
                      child: Text(
                        state.categoryLv1[index].name ?? '',
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: MyTextStyle.weight500With(
                                size: 16.height, lineHeight: 20.height)
                            .copyWith(color: Colors.white),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
