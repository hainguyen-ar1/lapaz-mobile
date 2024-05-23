import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/string.asset.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/gradient/my.gradient.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class ButtonNoneAnimate extends StatelessWidget {
  final Color? backgroundColor;
  final String? buttonContent;
  final Widget? textWidget;
  final double? width;
  final double? height;
  final Border? border;
  final double? borderRadius;
  final EdgeInsets? padding;
  final TextStyle? styleText;
  final Function() onTap;
  const ButtonNoneAnimate(
      {super.key,
      this.backgroundColor,
      this.buttonContent,
      required this.onTap,
      this.textWidget,
      this.width,
      this.height,
      this.styleText,
      this.border,
      this.padding,
      this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
        onTap: onTap,
        child: Container(
          width: width ?? 160,
          height: height ?? 40,
          alignment: Alignment.center,
          padding: padding,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius ?? 40),
              color: backgroundColor,
              border: backgroundColor == null
                  ? null
                  : (border ?? Border.all(color: MyColor.primayMain)),
              gradient:
                  backgroundColor != null ? null : MyGradient.gradientMain),
          child: textWidget ??
              Text(buttonContent ?? MyString.acceptButton,
                  style: styleText ??
                      MyTextStyle.heading5.copyWith(color: Colors.white)),
        ));
  }
}
