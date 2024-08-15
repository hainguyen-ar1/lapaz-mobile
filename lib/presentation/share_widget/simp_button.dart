import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';

class SimpleButton extends StatelessWidget {
  final TypeSimpButton type;
  final String content;
  final Widget? child;
  final double width;
  final double height;
  final TextStyle? textStyle;
  final VoidCallback onTap;
  final bool? enable;
  const SimpleButton(
      {super.key,
      required this.type,
      required this.content,
      required this.width,
      this.textStyle,
      this.child,
      required this.height,
      this.enable,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
      onTap: () {
        if (enable ?? true) onTap();
      },
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: (enable ?? true) ? type.color : Colors.grey,
          border: Border.all(
              color: (enable ?? true) ? type.borderColor : MyColor.neutral100,
              width: 3.width),
          borderRadius: BorderRadius.circular(16.height),
        ),
        child: Center(
          child: Align(
            alignment: Alignment.center,
            child: child ??
                Text(
                  content,
                  textAlign: TextAlign.center,
                  style: textStyle ??
                      MyTextStyle.weight700With(
                              size: 16.height, lineHeight: 24.height)
                          .copyWith(color: type.textColor),
                ),
          ),
        ),
      ),
    );
  }
}
