import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';

class SimpleButtonIcon extends StatelessWidget {
  final TypeSimpButton type;
  final String content;
  final double width;
  final double height;
  final double paddingIconText;
  final double paddingHorizontal;
  final TextStyle? textStyle;
  final VoidCallback onTap;
  final Widget icon;
  const SimpleButtonIcon(
      {super.key,
      required this.type,
      required this.content,
      required this.width,
      required this.icon,
      required this.paddingIconText,
      required this.paddingHorizontal,
      this.textStyle,
      required this.height,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: type.color,
          border: Border.all(color: type.borderColor, width: 3.width),
          borderRadius: BorderRadius.circular(16.height),
        ),
        child: Center(
          child: Align(
            alignment: Alignment.center,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: paddingHorizontal),
              child: Row(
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
                                size: 16.height, lineHeight: 24.height)
                            .copyWith(color: type.textColor),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
