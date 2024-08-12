import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/const/style/time.convert.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/presentation/chat/widget_conversation/info_message.dart';

class AnotherMessage extends StatelessWidget {
  final ItemConversation item;
  final bool showAvatar;
  const AnotherMessage(
      {super.key, required this.item, required this.showAvatar});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 284.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          showAvatar
              ? SizedBox(
                  height: 42.height,
                  width: 42.height,
                  child: item.userSendType == TypeUserLogin.talent
                      ? Image.asset(AssetPath().avatarIdol)
                      : item.userSendType == TypeUserLogin.admin
                          ? SvgPicture.asset(AssetPath().avtAdmin)
                          : Image.asset(AssetPath().avtIdol2),
                )
              : Container(
                  height: 42.height,
                  width: 42.height,
                  color: Colors.transparent,
                ),
          SizedBox(
            width: 8.width,
          ),
          InfoMessage(item: item, isAnother: true),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                (item.createdAt ?? '').revokeTimeZone().toHHmm(),
                style: MyTextStyle.weight500With(
                        size: 7.height, lineHeight: 9.height)
                    .copyWith(color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
