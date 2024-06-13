import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';

class IdolInfoMessage extends StatelessWidget {
  final ItemConversation item;
  final bool isAnother;
  const IdolInfoMessage(
      {super.key, required this.item, required this.isAnother});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      constraints: BoxConstraints(maxWidth: 234.0.toSizeWidth),
      decoration: BoxDecoration(
          // color: item.sendStatus == SendStatus.sending
          //     ? Colors.green
          //     : item.sendStatus == SendStatus.sent
          //         ? Colors.blue
          //         : Colors.red,
          color: isAnother ? MyColor.primary500 : MyColor.neutral50,
          borderRadius: BorderRadius.circular(24)),
      child: Text(
        item.content ?? '',
        style: MyTextStyle.weight500With(size: 14, lineHeight: 18)
            .copyWith(color: Colors.black),
      ),
    );
  }
}
