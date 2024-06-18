import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_order_cubit/conversation_order_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/bottom_input.global.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/conversation.global.dart';

class ConversationOrderPage extends StatelessWidget {
  final ConversationType conversationType = ConversationType.adminOrder;
  final int roomOrder;
  final double maxWidth;
  const ConversationOrderPage(
      {super.key, required this.roomOrder, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    print('---builder order page $roomOrder');
    context.read<ConversationOrderCubit>().emitRoomOrder(id: roomOrder);
    return Container(
      color: MyColor.bgrOrderChat,
      height: 672.height,
      child: (roomOrder == 0)
          ? const CircularProgressIndicator()
          : Column(
              children: [
                // Text('conversation vtuber page $roomVtuber'),
                Padding(
                  padding: EdgeInsets.only(left: 24.width, right: 24.width),
                  child: SizedBox(
                    height: 567.height,
                    child: BlocBuilder<ConversationOrderCubit,
                        ConversationOrderState>(
                      buildWhen: (previous, current) =>
                          previous.conversations != current.conversations ||
                          previous.sendMess != current.sendMess,
                      builder: (context, state) {
                        return ConversationGlobal(
                          listConversation: state.conversations,
                          currentUserId:
                              context.read<UserRepository>().getUser()?.id ?? 0,
                          conversationType: conversationType,
                          maxWidth: maxWidth,
                        );
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 24.width, vertical: 24.height),
                  child: BottomInputGlobal(conversationType: conversationType),
                )
              ],
            ),
    );
  }
}
