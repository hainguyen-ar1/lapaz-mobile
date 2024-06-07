import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';

enum IconLeftMenuIdolType { chat, order }

class IconLeftMenuIdol extends StatelessWidget {
  final bool isSelect;
  final IconLeftMenuIdolType type;
  const IconLeftMenuIdol(
      {super.key, required this.isSelect, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72.0.toSizeHeight,
      width: 72.0.toSizeWidth,
      color: isSelect ? MyColor.primary50 : Colors.white,
      child: Row(
        children: [
          Container(
            height: double.infinity,
            width: 4,
            color: isSelect ? MyColor.primary500 : Colors.white,
          ),
          SizedBox(
            width: 68.0.toSizeWidth,
            child: SvgPicture.asset(type.iconPath,
                color: isSelect ? MyColor.primary500 : MyColor.neutral500),
            //  Icon(
            //   type.icon,
            //   color: isSelect ? MyColor.primary500 : MyColor.neutral500,
            // ),
          ),
        ],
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
