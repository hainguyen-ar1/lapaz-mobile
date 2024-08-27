import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/data/repositories/message.repo.dart';
import 'package:lapaz/presentation/chat/widget_conversation/another_message.dart';
import 'package:lapaz/presentation/chat/widget_conversation/own_message.dart';
import 'package:lapaz/presentation/chat/tablet_conversation_cubit/tablet_conversation_cubit.dart';

class ConversationTablet extends StatelessWidget {
  final int currentUserId;
  const ConversationTablet({super.key, required this.currentUserId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TabletConversationCubit, TabletConversationState>(
      buildWhen: (previous, current) =>
          previous.sendMess != current.sendMess ||
          previous.conversations != current.conversations,
      builder: (context, state) {
        var roomId = context.read<TabletConversationCubit>().state.roomId;
        var dataMess = state.conversations;
        return ListView.separated(
          reverse: true,
          cacheExtent: 1000,
          addAutomaticKeepAlives: true,
          itemCount: state.conversations.length,
          itemBuilder: ((context, index) {
            var mess = dataMess[index];
            var messBefore =
                index == 0 ? ItemConversation() : dataMess[index - 1];
            var messNext = index == dataMess.length - 1
                ? ItemConversation()
                : dataMess[index + 1];
            if (mess.messageType == MessageType.noti) {
              return Center(
                child: Text(
                  mess.content ?? '',
                  style: MyTextStyle.weight500With(
                          size: 14.height, lineHeight: 18.height)
                      .copyWith(color: Colors.white),
                ),
              );
            }
            if (_isOnwUser(mess, currentUserId)) {
              return RepositoryProvider.value(
                value: MessageRepo(roomId: roomId, messId: mess.id ?? 0),
                child: OwnMessage(
                    item: mess, showAvatar: _isShowAvar(messNext, mess)),
              );
            }
            return AnotherMessage(
                item: mess, showAvatar: _isShowAvar(messNext, mess));
          }),
          separatorBuilder: (BuildContext context, int index) {
            var mess = dataMess[index];
            var messNext = index == dataMess.length - 1
                ? ItemConversation()
                : dataMess[index + 1];
            var nextIsAnother = mess.userId != messNext.userId;
            return SizedBox(
              height: nextIsAnother ? 16.height : 4.height,
            );
          },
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
