import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_button.admin.dart';

class SimpleButtonAdmin extends StatelessWidget {
  final TypeButtonAdmin type;
  final String content;
  final double width;
  final double height;
  final double paddingIconText;
  final TextStyle? textStyle;
  final VoidCallback onTap;
  final Widget icon;
  final bool enable;
  const SimpleButtonAdmin(
      {super.key,
      required this.type,
      required this.content,
      required this.width,
      required this.icon,
      required this.paddingIconText,
      this.textStyle,
      required this.enable,
      required this.height,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
      onTap:
          // onTap,
          () {
        if (enable) {
          onTap();
        }
      },
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: enable ? type.color : MyColor.neutral200,
          border: Border.all(
              color: enable ? type.borderColor : MyColor.neutral100,
              width: 3.0.toSizeWidth),
          borderRadius: BorderRadius.circular(16.0.toSizeHeight),
        ),
        child: Center(
          child: Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon,
                SizedBox(
                  width: paddingIconText,
                ),
                Text(
                  content,
                  textAlign: TextAlign.center,
                  style: textStyle ??
                      MyTextStyle.weight700With(
                              size: 16.height, lineHeight: 23.height)
                          .copyWith(color: type.textColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
