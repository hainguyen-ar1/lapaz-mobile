import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';

class SimpleButtonVoice extends StatelessWidget {
  final ConversationType type;
  final String content;
  final double width;
  final double height;
  final double paddingIconText;
  final TextStyle? textStyle;
  final VoidCallback onTap;
  final Widget icon;
  final Color colorBorder;
  const SimpleButtonVoice(
      {super.key,
      required this.type,
      required this.content,
      required this.width,
      required this.icon,
      required this.paddingIconText,
      this.textStyle,
      required this.height,
      required this.onTap,
      required this.colorBorder});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: type.getColor().voiceBackground,
          border: Border.all(
              // color: Colors.green,
              color: colorBorder,
              width: 3.0.toSizeWidth),
          borderRadius: BorderRadius.circular(16.0.toSizeHeight),
        ),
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
                Text(
                  content,
                  textAlign: TextAlign.center,
                  style: textStyle ??
                      MyTextStyle.weight700With(
                              size: 16.height, lineHeight: 23.height)
                          .copyWith(color: type.getColor().ownerText),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
