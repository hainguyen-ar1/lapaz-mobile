import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/icon_menu.kitchen.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu_kitchen_cubit/menu_kitchen_cubit.dart';

class LeftMenuKitchen extends StatelessWidget {
  const LeftMenuKitchen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76.width,
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: MyColor.neutral100),
        ),
      ),
      child: BlocBuilder<MenuKitchenCubit, MenuKitchenState>(
        buildWhen: (previous, current) =>
            previous.typeSelected != current.typeSelected,
        builder: (context, state) {
          return Column(
            children: [
              Container(
                height: 72.height,
                width: 76.width,
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: MyColor.neutral100),
                  ),
                ),
                child: Image.asset(
                  AssetPath().logoLapaz,
                  height: 24.height,
                  width: 39.width,
                ),
              ),
              IconMenuKitchen(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuKitchenType.order),
              IconMenuKitchen(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuKitchenType.chat),
            ],
          );
        },
      ),
    );
  }
}
