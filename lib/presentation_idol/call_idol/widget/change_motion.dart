import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/admin/get_list_motion.res.dart';

class ItemMotion extends StatelessWidget {
  final DataListMotion motion;
  final DataListMotion select;
  const ItemMotion({super.key, required this.motion, required this.select});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34.height,
      decoration: BoxDecoration(
        color: motion.id == select.id ? MyColor.primary300 : MyColor.neutral100,
        borderRadius: BorderRadius.all(Radius.circular(8.height)),
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 8.height, left: 3.width, right: 3.width),
        child: Text(
          motion.nameView ?? '',
          style:
              MyTextStyle.weight500With(size: 12.height, lineHeight: 18.height)
                  .copyWith(color: MyColor.neutral900),
        ),
      ),
    );
  }
}
