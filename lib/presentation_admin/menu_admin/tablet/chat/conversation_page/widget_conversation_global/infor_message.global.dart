import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_kitchen_cubit/conversation_kitchen_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_operation_cubit/conversation_operation_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_order_cubit/conversation_order_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_vtuber_cubit/conversation_vtuber_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/voice_message_cubit/voice_message_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/voice_mess.global.dart';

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
    switch (item.messageType) {
      case MessageType.text:
        return TextMessGlobal(
            key: ValueKey('conversation_key_${item.id}'),
            maxWidth: maxWidth,
            item: item,
            isAnother: isAnother,
            conversationType: conversationType);
      case MessageType.voice:
        return (item.documentsVoice != null && item.documentsVoice!.isNotEmpty)
            ? BlocProvider(
                lazy: false,
                key: ValueKey('conversation_key_${item.id ?? -1}'),
                create: (context) => getVoiceCubit(
                    context: context, type: conversationType, item: item),
                child: VoiceMessGlobal(
                    maxWidth: maxWidth,
                    item: item,
                    isAnother: isAnother,
                    conversationType: conversationType),
              )
            : const SizedBox();
      default:
        return TextMessGlobal(
            key: ValueKey('conversation_key_${item.id}'),
            maxWidth: maxWidth,
            item: item,
            isAnother: isAnother,
            conversationType: conversationType);
    }
  }
}

VoiceMessageCubit getVoiceCubit({
  required BuildContext context,
  required ConversationType type,
  required ItemConversation item,
}) {
  switch (type) {
    case ConversationType.adminOrder:
      return context
          .read<ConversationOrderCubit>()
          .getVoiceMessageCubit(item.id ?? -1);
    case ConversationType.adminVtuber:
      return context
          .read<ConversationVtuberCubit>()
          .getVoiceMessageCubit(item.id ?? -1);
    case ConversationType.adminOperation:
      return context
          .read<ConversationOperationCubit>()
          .getVoiceMessageCubit(item.id ?? -1);
    case ConversationType.adminKitchen:
      return context
          .read<ConversationKitchenCubit>()
          .getVoiceMessageCubit(item.id ?? -1);
    case ConversationType.vtuberAdmin:
      return VoiceMessageCubit(uriVoice: 'uriVoice', item: ItemConversation());
    case ConversationType.customer:
      //#webC
      return VoiceMessageCubit(uriVoice: 'uriVoice', item: ItemConversation());
  }
}

class TextMessGlobal extends StatelessWidget {
  final double maxWidth;
  final ItemConversation item;
  final bool isAnother;
  final ConversationType conversationType;
  const TextMessGlobal(
      {super.key,
      required this.maxWidth,
      required this.item,
      required this.isAnother,
      required this.conversationType});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.height),
      constraints: BoxConstraints(maxWidth: maxWidth),
      decoration: BoxDecoration(
          color: isAnother
              ? conversationType.getColor().otherBackground
              : conversationType.getColor().ownerBackground,
          borderRadius: BorderRadius.circular(24)),
      child: Text(
        item.content ?? '',
        style: MyTextStyle.weight500With(size: 14.height, lineHeight: 18.height)
            .copyWith(
                color: isAnother
                    ? conversationType.getColor().otherText
                    : conversationType.getColor().ownerText),
      ),
    );
  }
}
