import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/repositories/message.repo.dart';
import 'package:lapaz/presentation/chat/widget_conversation/info_message.dart';

class OwnMessage extends StatelessWidget {
  final ItemConversation item;
  final bool showAvatar;
  const OwnMessage({super.key, required this.item, required this.showAvatar});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 304.width,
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
                                  size: 7.height, lineHeight: 9.height)
                              .copyWith(color: Colors.white),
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
                                      size: 7.height, lineHeight: 9.height)
                                  .copyWith(color: Colors.white),
                            );
                          }),
                  Text(
                    (item.createdAt ?? '').revokeTimeZone().toHHmm(),
                    style: MyTextStyle.weight500With(
                            size: 7.height, lineHeight: 9.height)
                        .copyWith(color: Colors.white),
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
                        color: Colors.white,
                      ),
                    )
                  : const SizedBox(),
              InfoMessage(item: item, isAnother: false),
              SizedBox(
                width: 8.width,
              ),
              showAvatar
                  ? SizedBox(
                      height: 42.height,
                      width: 42.height,
                      child: SvgPicture.asset(AssetPath().avtUser),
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
