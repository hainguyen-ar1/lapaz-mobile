import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/data/repositories/message.repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/another_message.global.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/own_message.global.dart';

class ConversationGlobal extends StatelessWidget {
  final List<ItemConversation> listConversation;
  final int currentUserId;
  final ConversationType conversationType;
  final double maxWidth;
  final int roomId;
  const ConversationGlobal({
    super.key,
    required this.listConversation,
    required this.currentUserId,
    required this.conversationType,
    required this.maxWidth,
    required this.roomId,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      reverse: true,
      addAutomaticKeepAlives: true,
      itemCount: listConversation.length,
      itemBuilder: ((context, index) {
        var mess = listConversation[index];
        // var messBefore =
        //     index == 0 ? ItemConversation() : listConversation[index - 1];
        var messNext = index == listConversation.length - 1
            ? ItemConversation()
            : listConversation[index + 1];
        if (mess.messageType == MessageType.noti) {
          return Center(
            child: Text(
              mess.content ?? '',
              style: const TextStyle(
                color: Colors.black,
                fontSize: 14,
              ),
            ),
          );
        }
        if (_isOnwUser(mess, currentUserId)) {
          return RepositoryProvider.value(
            value: MessageRepo(roomId: roomId, messId: mess.id ?? 0),
            child: OwnMessageGlobal(
              item: mess,
              showAvatar: _isShowAvar(messNext, mess),
              conversationType: conversationType,
              maxWidth: maxWidth,
              roomId: roomId,
            ),
          );
        }
        return WrapDisableMultiClick(
          onTap: () {
            context
                .read<ConversationGlobalRepository>()
                .readMessage(roomId: roomId);
          },
          child: AnotherMessageGlobal(
            item: mess,
            showAvatar: _isShowAvar(messNext, mess),
            conversationType: conversationType,
            maxWidth: maxWidth,
          ),
        );
      }),
      separatorBuilder: (BuildContext context, int index) {
        var mess = listConversation[index];
        var messNext = index == listConversation.length - 1
            ? ItemConversation()
            : listConversation[index + 1];
        var nextIsAnother = mess.userId != messNext.userId;
        return SizedBox(
          height: nextIsAnother ? 16.height : 4.height,
        );
      },
    );
  }
}

bool _isOnwUser(ItemConversation message, int currentUserId) {
  return currentUserId == message.userId;
}

bool _isShowAvar(ItemConversation messageNext, ItemConversation message) {
  var nextUserId = messageNext.userId;
  var currentUserId = message.userId;
  return nextUserId != currentUserId;
}
