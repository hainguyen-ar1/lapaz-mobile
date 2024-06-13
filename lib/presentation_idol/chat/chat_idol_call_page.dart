import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/chat/get_conversation.res.dart';
import 'package:lapaz/presentation_idol/chat/idol_conversation_cubit/idol_conversation_cubit.dart';
import 'package:lapaz/presentation_idol/chat/widget_idol_conversation/idol_another_message.dart';
import 'package:lapaz/presentation_idol/chat/widget_idol_conversation/idol_bottom_input.dart';
import 'package:lapaz/presentation_idol/chat/widget_idol_conversation/idol_own_message.dart';

class ChatInIdolCallPage extends StatelessWidget {
  final int currentUserId;
  const ChatInIdolCallPage({super.key, required this.currentUserId});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400.0.toSizeWidth,
      height: MediaQuery.of(context).size.height - 72.0.toSizeHeight,
      decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            left: BorderSide(color: MyColor.neutral100),
          )),
      child: Padding(
        padding:
            EdgeInsets.symmetric(horizontal: 24.width, vertical: 24.height),
        child: Column(
          children: [
            Expanded(
              child: BlocBuilder<IdolConversationCubit, IdolConversationState>(
                buildWhen: (previous, current) =>
                    previous.conversations != current.conversations ||
                    previous.sendMess != current.sendMess,
                builder: (context, state) {
                  var dataMess = state.conversations;
                  return ListView.separated(
                    reverse: true,
                    addAutomaticKeepAlives: true,
                    itemCount: state.conversations.length,
                    itemBuilder: ((context, index) {
                      var mess = dataMess[index];
                      var messBefore =
                          index == 0 ? ItemConversation() : dataMess[index - 1];
                      var messNext = index == dataMess.length - 1
                          ? ItemConversation()
                          : dataMess[index + 1];
                      if (_isOnwUser(mess, currentUserId)) {
                        return IdolOwnMessage(
                            item: mess,
                            showAvatar: _isShowAvar(messNext, mess));
                      }
                      return IdolAnotherMessage(
                          item: mess, showAvatar: _isShowAvar(messNext, mess));
                    }),
                    separatorBuilder: (BuildContext context, int index) {
                      var mess = dataMess[index];
                      var messNext = index == dataMess.length - 1
                          ? ItemConversation()
                          : dataMess[index + 1];
                      var nextIsAnother = mess.userId != messNext.userId;
                      return SizedBox(
                        height: nextIsAnother ? 16 : 4,
                      );
                    },
                  );
                },
              ),
            ),
            SizedBox(
              height: 16.height,
            ),
            IdolBottomInput()
          ],
        ),
      ),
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
