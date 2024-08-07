import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'menu_talent_cubit/menu_talent_cubit.dart';

enum IconLeftMenuIdolType {
  calendar,
  messsage,
}

class IconMenuTalent extends StatelessWidget {
  final IconLeftMenuIdolType typeSelect;
  final IconLeftMenuIdolType type;
  const IconMenuTalent(
      {super.key, required this.typeSelect, required this.type});

  @override
  Widget build(BuildContext context) {
    var isSelect = typeSelect == type;
    return WrapDisableMultiClick(
      onTap: () {
        context.read<MenuTalentCubit>().changeSelect(type: type);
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
              width: 64,
              child: SvgPicture.asset(type.iconPath,
                  color: isSelect ? MyColor.primary500 : MyColor.neutral400),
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
      case IconLeftMenuIdolType.calendar:
        return AssetPath().icCelender;
      case IconLeftMenuIdolType.messsage:
        return AssetPath().icMessage;
    }
  }

  String get title {
    switch (this) {
      case IconLeftMenuIdolType.calendar:
        return StringContent.titleCelenderTalent.text;
      case IconLeftMenuIdolType.messsage:
        return StringContent.titleMessageTalent.text;
    }
  }
}
