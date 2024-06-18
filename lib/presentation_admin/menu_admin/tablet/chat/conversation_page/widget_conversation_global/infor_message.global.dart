import 'package:flutter/material.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';

class InfoMessageGlobal extends StatelessWidget {
  final double maxWidth;
  final ItemConversation item;
  final bool isAnother;
  final ConversationType conversationType;
  const InfoMessageGlobal(
      {super.key,
      required this.item,
      required this.isAnother,
      required this.conversationType,
      required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      constraints: BoxConstraints(maxWidth: maxWidth),
      decoration: BoxDecoration(
          color: isAnother
              ? conversationType.getColor().otherBackground
              : conversationType.getColor().ownerBackground,
          borderRadius: BorderRadius.circular(24)),
      child: Text(
        item.content ?? '',
        style: MyTextStyle.weight500With(size: 14, lineHeight: 18).copyWith(
            color: isAnother
                ? conversationType.getColor().otherText
                : conversationType.getColor().ownerText),
      ),
    );
  }
}
