import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/presentation_idol/call_idol/manager_idol_cubit/manager_idol_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/icon_left_menu.dart';

class LeftMenuIdolCall extends StatelessWidget {
  const LeftMenuIdolCall({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76.width,
      height: double.infinity,
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: MyColor.neutral100),
        ),
      ),
      child: BlocBuilder<ManagerIdolCubit, ManagerIdolState>(
        buildWhen: (previous, current) =>
            previous.menuSelected != current.menuSelected,
        builder: (context, state) {
          return Column(
            children: [
              SizedBox(
                height: 72.height,
                width: 76.width,
                child: Image.asset(
                  AssetPath().logoLapaz,
                  height: 24.height,
                  width: 39.height,
                ),
              ),
              IconLeftMenuIdol(
                isSelect: state.menuSelected == IconLeftMenuIdolType.order,
                type: IconLeftMenuIdolType.order,
                onTap: () {
                  context
                      .read<ManagerIdolCubit>()
                      .changeSelectedMenu(type: IconLeftMenuIdolType.order);
                },
              ),
              IconLeftMenuIdol(
                isSelect: state.menuSelected == IconLeftMenuIdolType.chat,
                type: IconLeftMenuIdolType.chat,
                onTap: () {
                  context
                      .read<ManagerIdolCubit>()
                      .changeSelectedMenu(type: IconLeftMenuIdolType.chat);
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
