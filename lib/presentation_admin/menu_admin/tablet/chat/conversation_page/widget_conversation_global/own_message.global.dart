import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/data/repositories/message.repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/infor_message.global.dart';

class OwnMessageGlobal extends StatelessWidget {
  final ItemConversation item;
  final bool showAvatar;
  final ConversationType conversationType;
  final double maxWidth;
  final int roomId;

  const OwnMessageGlobal(
      {super.key,
      required this.item,
      required this.showAvatar,
      required this.conversationType,
      required this.maxWidth,
      required this.roomId});

  @override
  Widget build(BuildContext context) {
    var idListen = context.read<MessageRepo>().messId;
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
                  (item.read ?? false)
                      ? Text(
                          StringContent.read.text,
                          // 'api ${StringContent.read.text} - ${item.id ?? 0} ',
                          style: MyTextStyle.weight500With(
                                  size: 12.height, lineHeight: 14.height)
                              .copyWith(color: Colors.black),
                        )
                      : StreamBuilder<ItemConversation>(
                          stream: context
                              .read<MessageRepo>()
                              .listenMessageFirebase(),
                          builder: (context, snapshot) {
                            return Text(
                              (snapshot.data?.read ?? false)
                                  ? StringContent.read.text
                                  : StringContent.unread.text,
                              // ? 'stream $idListen ${StringContent.read.text} - ${item.id ?? 0} '
                              // : 'stream $idListen ${StringContent.unread.text} - ${item.id ?? 0}',

                              style: MyTextStyle.weight500With(
                                      size: 12.height, lineHeight: 14.height)
                                  .copyWith(color: Colors.black),
                            );
                          }),
                  Text(
                    (item.createdAt ?? '').revokeTimeZone().toHHmm(),
                    style: MyTextStyle.weight500With(
                            size: 12.height, lineHeight: 14.height)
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
                width: 8.width,
              ),
              showAvatar
                  ? SizedBox(
                      height: 42.height,
                      width: 42.height,
                      child: item.userSendType?.avatarUserLogin,
                      // child: Image.asset(AssetPath().avtIdol2),
                    )
                  : Container(
                      height: 42.height,
                      width: 42.height,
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
