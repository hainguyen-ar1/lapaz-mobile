import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu_kitchen_cubit/menu_kitchen_cubit.dart';

enum IconLeftMenuKitchenType { order, chat }

class IconMenuKitchen extends StatelessWidget {
  final IconLeftMenuKitchenType typeSelect;
  final IconLeftMenuKitchenType type;
  final Function onTapOutSide;

  const IconMenuKitchen(
      {super.key,
      required this.typeSelect,
      required this.type,
      required this.onTapOutSide});

  @override
  Widget build(BuildContext context) {
    var isSelect = typeSelect == type;
    return WrapDisableMultiClick(
      onTap: () {
        context.read<MenuKitchenCubit>().changeSelected(type);
        onTapOutSide();
      },
      child: Container(
        height: 72.height,
        width: 72.width,
        color: isSelect ? MyColor.primary50 : Colors.white,
        child: Row(
          children: [
            Container(
              height: double.infinity,
              width: 4.width,
              color: isSelect ? MyColor.primary500 : Colors.white,
            ),
            SizedBox(
              width: 68.width,
              child: SvgPicture.asset(type.iconPath,
                  color: isSelect ? MyColor.primary500 : MyColor.neutral400),
            ),
          ],
        ),
      ),
    );
  }
}

extension ValueIconType on IconLeftMenuKitchenType {
  String get iconPath {
    switch (this) {
      case IconLeftMenuKitchenType.order:
        return AssetPath().icOrder;
      case IconLeftMenuKitchenType.chat:
        return AssetPath().icChat;
    }
  }
}
