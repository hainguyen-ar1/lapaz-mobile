import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';

enum IconLeftMenuIdolType { chat, order }

class IconLeftMenuIdol extends StatelessWidget {
  final bool isSelect;
  final IconLeftMenuIdolType type;
  final Function() onTap;
  final double? sizeIcon;
  const IconLeftMenuIdol(
      {super.key,
      required this.isSelect,
      required this.type,
      this.sizeIcon,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
      onTap: onTap,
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
            Container(
              width: 68.width,
              // width: sizeIcon ?? 68.width,
              alignment: Alignment.center,
              child: SvgPicture.asset(type.iconPath,
                  width: sizeIcon ?? 68.width,
                  height: sizeIcon ?? 68.width,
                  color: isSelect ? MyColor.primary500 : MyColor.neutral500),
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

extension ValueIconType on IconLeftMenuIdolType {
  String get iconPath {
    switch (this) {
      case IconLeftMenuIdolType.chat:
        return AssetPath().icMess;
      case IconLeftMenuIdolType.order:
        return AssetPath().icOrderIdol;
    }
  }
}
