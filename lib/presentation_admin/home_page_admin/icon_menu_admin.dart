import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/presentation_admin/home_page_admin/menu_admin_cubit/menu_admin_cubit.dart';

enum IconLeftMenuAdminType {
  tablet,
  speaker,
  zone,
  device,
  product,
  order,
  vtuber,
  background
}

class IconMenuAdmin extends StatelessWidget {
  final IconLeftMenuAdminType typeSelect;
  final IconLeftMenuAdminType type;
  final Function onTap;
  const IconMenuAdmin(
      {super.key,
      required this.typeSelect,
      required this.type,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    var isSelect = typeSelect == type;
    return WrapDisableMultiClick(
      onTap: () {
        // context.read<MenuAdminCubit>().changeSelect(type: type);
        onTap();
      },
      child: Container(
        height: 72,
        width: 72,
        color: isSelect ? MyColor.primary50 : Colors.white,
        child: Row(
          children: [
            Container(
              height: double.infinity,
              width: 4,
              color: isSelect ? MyColor.primary500 : Colors.white,
            ),
            SizedBox(
              width: 67,
              child: SvgPicture.asset(
                type.iconPath,
                color: isSelect ? MyColor.primary500 : MyColor.neutral400,
                width: 24,
                height: 24,
              ),
              //  Icon(
              //   type.icon,
              //   color: isSelect ? MyColor.primary500 : MyColor.neutral500,
              // ),
            ),
          ],
        ),
      ),
    );
  }
}

extension ValueIconType on IconLeftMenuAdminType {
  String get iconPath {
    switch (this) {
      case IconLeftMenuAdminType.tablet:
        return AssetPath().icMenuTablet;
      case IconLeftMenuAdminType.speaker:
        return AssetPath().icMenuSpeaker;
      case IconLeftMenuAdminType.zone:
        return AssetPath().icMenuZone;
      case IconLeftMenuAdminType.device:
        return AssetPath().icMenuDevice;
      case IconLeftMenuAdminType.product:
        return AssetPath().icMenuProduct;
      case IconLeftMenuAdminType.order:
        return AssetPath().icMenuOrder;
      case IconLeftMenuAdminType.vtuber:
        return AssetPath().icMenuVtuber;
      case IconLeftMenuAdminType.background:
        return AssetPath().icMenuBackground;
    }
  }

  String get title {
    switch (this) {
      case IconLeftMenuAdminType.tablet:
        return StringContent.titleMenuTablet.text;
      case IconLeftMenuAdminType.speaker:
        return StringContent.titleMenuSpeaker.text;
      case IconLeftMenuAdminType.zone:
        return StringContent.titleMenuZone.text;
      case IconLeftMenuAdminType.device:
        return StringContent.titleMenuDevice.text;
      case IconLeftMenuAdminType.product:
        return StringContent.titleMenuProduct.text;
      case IconLeftMenuAdminType.order:
        return StringContent.titleMenuOrder.text;
      case IconLeftMenuAdminType.vtuber:
        return StringContent.titleMenuVtuber.text;
      case IconLeftMenuAdminType.background:
        return StringContent.titleMenuBackground.text;
    }
  }
}
