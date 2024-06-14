import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';

class InfoMessage extends StatelessWidget {
  final ItemConversation item;
  final bool isAnother;
  const InfoMessage({super.key, required this.item, required this.isAnother});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(vertical: 12.height, horizontal: 16.width),
      constraints: BoxConstraints(maxWidth: 234.0.toSizeWidth),
      decoration: BoxDecoration(
          color: isAnother ? Colors.white : MyColor.primary500,
          borderRadius: BorderRadius.circular(24)),
      child: Text(
        item.content ?? '',
        style: MyTextStyle.weight500With(size: 14.height, lineHeight: 18.height)
            .copyWith(color: Colors.black),
      ),
    );
  }
}
