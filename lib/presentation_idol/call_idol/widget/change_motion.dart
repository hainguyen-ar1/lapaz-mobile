import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/admin/get_list_motion.res.dart';

class ItemMotion extends StatelessWidget {
  final DataListMotion motion;
  final DataListMotion select;
  final Color colorMotion;
  final bool isAdmin;
  const ItemMotion(
      {super.key,
      required this.motion,
      required this.select,
      required this.isAdmin,
      required this.colorMotion});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: isAdmin ? ((663 - 30 * 5).width / 4) : 196,
          height: 160.height,
          decoration: BoxDecoration(
            border: Border.all(
              color: motion.id == select.id
                  ? MyColor.primary500
                  : Colors.transparent,
              width: motion.id == select.id ? 3 : 0,
            ),
            color: colorMotion,
            // color: motion.id == select.id ? MyColor.primary300 : MyColor.neutral100,
            borderRadius: BorderRadius.all(Radius.circular(8.height)),
          ),
          alignment: Alignment.center,
          child: Padding(
            padding:
                EdgeInsets.only(top: 8.height, left: 3.width, right: 3.width),
            child: Text(
              motion.nameView ?? '',
              textAlign: TextAlign.center,
              style: MyTextStyle.weight500With(
                      size: 24.height, lineHeight: 32.height)
                  .copyWith(color: MyColor.neutral900),
            ),
          ),
        ),
        Container(
          width: isAdmin ? ((663 - 30 * 5).width / 4) : 196,
          height: 160.height,
          color: motion.id == select.id
              ? Colors.black.withOpacity(0.4)
              : Colors.transparent,
          child: motion.id == select.id
              ? Icon(
                  Icons.done,
                  size: 24.height,
                  color: Colors.white,
                )
              : const SizedBox(),
        )
      ],
    );
  }
}
