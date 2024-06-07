import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/presentation_idol/call_idol/widget/icon_left_menu.dart';

class LeftMenuIdolCall extends StatelessWidget {
  const LeftMenuIdolCall({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76.0.toSizeWidth,
      height: MediaQuery.of(context).size.height - 72.0.toSizeHeight,
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: MyColor.neutral100),
        ),
      ),
      child: const Column(
        children: [
          IconLeftMenuIdol(isSelect: false, type: IconLeftMenuIdolType.order),
          IconLeftMenuIdol(isSelect: true, type: IconLeftMenuIdolType.chat),
        ],
      ),
    );
  }
}
