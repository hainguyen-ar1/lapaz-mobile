import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/infor_message.global.dart';

class OwnMessageGlobal extends StatelessWidget {
  final ItemConversation item;
  final bool showAvatar;
  final ConversationType conversationType;
  final double maxWidth;
  const OwnMessageGlobal(
      {super.key,
      required this.item,
      required this.showAvatar,
      required this.conversationType,
      required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 450.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '既読',
                    style: MyTextStyle.weight500With(
                            size: 7.height, lineHeight: 9.height)
                        .copyWith(color: Colors.black),
                  ),
                  Text(
                    (item.createdAt ?? '').revokeTimeZone().toHHmm(),
                    style: MyTextStyle.weight500With(
                            size: 7.height, lineHeight: 9.height)
                        .copyWith(color: Colors.black),
                  ),
                ],
              ),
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
              InfoMessageGlobal(
                item: item,
                isAnother: false,
                conversationType: conversationType,
                maxWidth: maxWidth,
              ),
              SizedBox(
                width: 8.0.toSizeWidth,
              ),
              showAvatar
                  ? SizedBox(
                      height: 42.0.toSizeHeight,
                      width: 42.0.toSizeHeight,
                      child: item.userSendType?.avatarUserLogin,
                      // child: Image.asset(AssetPath().avtIdol2),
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
