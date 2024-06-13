import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/presentation_idol/chat/widget_idol_conversation/idol_info_message.dart';

class IdolOwnMessage extends StatelessWidget {
  final ItemConversation item;
  final bool showAvatar;
  const IdolOwnMessage(
      {super.key, required this.item, required this.showAvatar});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 284.0.toSizeWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              item.sendStatus == SendStatus.sending
                  ? Container(
                      height: 16.height,
                      width: 16.height,
                      padding: const EdgeInsets.only(right: 2),
                      child: const CircularProgressIndicator(
                        strokeWidth: 1,
                        color: MyColor.neutral200,
                      ),
                    )
                  : const SizedBox(),
              IdolInfoMessage(item: item, isAnother: false),
              SizedBox(
                width: 8.0.toSizeWidth,
              ),
              showAvatar
                  ? SizedBox(
                      height: 42.0.toSizeHeight,
                      width: 42.0.toSizeHeight,
                      child: Image.asset(AssetPath().avtIdol2),
                    )
                  : Container(
                      height: 42.0.toSizeHeight,
                      width: 42.0.toSizeHeight,
                      color: Colors.transparent,
                    ),
            ],
          ),
          item.sendStatus == SendStatus.error
              ? Text(
                  StringContent.messSendFailure.text,
                  style: MyTextStyle.weight400With(
                          size: 12.height, lineHeight: 16.height)
                      .copyWith(color: Colors.red),
                )
              : const SizedBox()
        ],
      ),
    );
  }
}
