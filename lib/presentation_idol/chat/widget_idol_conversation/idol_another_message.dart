import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/type_user.login.dart';
import 'package:lapaz/presentation_idol/chat/widget_idol_conversation/idol_info_message.dart';

class IdolAnotherMessage extends StatelessWidget {
  final ItemConversation item;
  final bool showAvatar;
  const IdolAnotherMessage(
      {super.key, required this.item, required this.showAvatar});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 284.0.toSizeWidth,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          showAvatar
              ? SizedBox(
                  height: 42.0.toSizeHeight,
                  width: 42.0.toSizeHeight,
                  child: item.userSendType == TypeUserLogin.tablet
                      ? SvgPicture.asset(AssetPath().avtUser)
                      : item.userSendType == TypeUserLogin.admin
                          ? SvgPicture.asset(AssetPath().avtAdmin)
                          : SvgPicture.asset(AssetPath().avtUser),
                )
              : Container(
                  height: 42.0.toSizeHeight,
                  width: 42.0.toSizeHeight,
                  color: Colors.transparent,
                ),
          SizedBox(
            width: 8.0.toSizeWidth,
          ),
          IdolInfoMessage(item: item, isAnother: true)
        ],
      ),
    );
  }
}
