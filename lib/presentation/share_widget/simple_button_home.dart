import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';

class SimpleButtonHome extends StatelessWidget {
  final TypeSimpButton type;
  final String content;
  final String content2;
  final double width;
  final double height;
  final double paddingIconText;
  final double paddingHorizontal;
  final TextStyle? textStyle;
  final VoidCallback onTap;
  final Widget icon;
  const SimpleButtonHome(
      {super.key,
      required this.type,
      required this.content,
      required this.content2,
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
        padding: EdgeInsets.symmetric(horizontal: paddingHorizontal),
        child: Center(
          child: Align(
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon,
                SizedBox(
                  width: paddingIconText,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FittedBox(
                        child: Text(
                          content,
                          textAlign: TextAlign.center,
                          style: textStyle ??
                              MyTextStyle.weight700With(
                                      size: 20.height, lineHeight: 29.height)
                                  .copyWith(color: type.textColor),
                        ),
                      ),
                      Text(
                        content2,
                        textAlign: TextAlign.center,
                        style: textStyle ??
                            MyTextStyle.weight700With(
                                    size: 14.height, lineHeight: 20.height)
                                .copyWith(color: type.textColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
