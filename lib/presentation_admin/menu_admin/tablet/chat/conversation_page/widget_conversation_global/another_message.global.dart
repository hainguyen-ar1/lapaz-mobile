import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/infor_message.global.dart';

class AnotherMessageGlobal extends StatelessWidget {
  final double maxWidth;
  final ItemConversation item;
  final bool showAvatar;
  final ConversationType conversationType;
  const AnotherMessageGlobal(
      {super.key,
      required this.item,
      required this.showAvatar,
      required this.conversationType,
      required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 430.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          showAvatar
              ? SizedBox(
                  height: 42.height,
                  width: 42.width,
                  child: (item.userSendType != null)
                      ? item.userSendType?.avatarUserLogin
                      : Container(
                          height: 42.height,
                          width: 42.height,
                          color: Colors.transparent,
                        ),
                )
              : Container(
                  height: 42.height,
                  width: 42.width,
                  color: Colors.transparent,
                ),
          SizedBox(
            width: 8.width,
          ),
          InfoMessageGlobal(
            item: item,
            isAnother: true,
            conversationType: conversationType,
            maxWidth: maxWidth,
          ),
          Text(
            (item.createdAt ?? '').revokeTimeZone().toHHmm(),
            style: MyTextStyle.weight500With(
                    size: 12.height, lineHeight: 14.height)
                .copyWith(color: Colors.black),
          ),
        ],
      ),
    );
  }
}
