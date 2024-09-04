import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/presentation/chat/tablet_conversation_cubit/tablet_conversation_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/voice_mess.global.dart';

class InfoMessage extends StatelessWidget {
  final ItemConversation item;
  final bool isAnother;
  const InfoMessage({super.key, required this.item, required this.isAnother});

  @override
  Widget build(BuildContext context) {
    switch (item.messageType) {
      case MessageType.text:
        return TextMess(item: item, isAnother: isAnother);
      case MessageType.voice:
        // return VoiceMess(
        //     key: ValueKey('conversation_key_${item.id}'),
        //     item: item,
        //     isAnother: isAnother);
        return (item.documentsVoice != null && item.documentsVoice!.isNotEmpty)
            ? BlocProvider(
                lazy: false,
                key: ValueKey('conversation_bloc_key_${item.id ?? -1}'),
                create: (context) => context
                    .read<TabletConversationCubit>()
                    .getMessageVoiceCubit(item.id ?? -1),
                child: Builder(builder: (context) {
                  return VoiceMessGlobal(
                      maxWidth: 284.width,
                      item: item,
                      isAnother: isAnother,
                      conversationType: ConversationType.adminOrder);
                }),
              )
            : const SizedBox();
      default:
        return TextMess(item: item, isAnother: isAnother);
    }
  }
}

class TextMess extends StatelessWidget {
  final ItemConversation item;
  final bool isAnother;
  const TextMess({super.key, required this.item, required this.isAnother});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 284.width,
      padding: EdgeInsets.symmetric(vertical: 12.height, horizontal: 16.width),
      constraints: BoxConstraints(maxWidth: 284.width),
      decoration: BoxDecoration(
          color: isAnother ? Colors.white : MyColor.primary500,
          borderRadius: BorderRadius.circular(24)),
      child: Text(
        item.content ?? '',
        style: MyTextStyle.weight500With(size: 14.height, lineHeight: 18.height)
            .copyWith(color:isAnother? Colors.black : Colors.white),
      ),
    );
  }
}
