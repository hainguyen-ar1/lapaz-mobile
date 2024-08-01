import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'icon_menu_idol.dart';
import 'menu_talent_cubit/menu_talent_cubit.dart';

class LeftMenuIdol extends StatelessWidget {
  const LeftMenuIdol({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: MyColor.neutral100),
        ),
      ),
      child: BlocBuilder<MenuTalentCubit, MenuTalentState>(
        buildWhen: (previous, current) =>
            previous.typeSelected != current.typeSelected,
        builder: (context, state) {
          return Column(
            children: [
              IconMenuTalent(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuIdolType.calendar),
              IconMenuTalent(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuIdolType.messsage),
            ],
          );
        },
      ),
    );
  }
}
