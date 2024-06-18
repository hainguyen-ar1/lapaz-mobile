import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_vtuber_cubit/conversation_vtuber_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/bottom_input.global.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/conversation.global.dart';

class ConversationVtuberPage extends StatelessWidget {
  final ConversationType conversationType = ConversationType.adminVtuber;
  final int roomVtuber;
  const ConversationVtuberPage({super.key, required this.roomVtuber});

  @override
  Widget build(BuildContext context) {
    print('---builder vtuber page $roomVtuber');
    return Container(
      color: MyColor.bgrVtuberChat,
      height: 672.height,
      child: Column(
        children: [
          // Text('conversation vtuber page $roomVtuber'),
          SizedBox(
            height: 567.height,
            child:
                BlocBuilder<ConversationVtuberCubit, ConversationVtuberState>(
              buildWhen: (previous, current) =>
                  previous.conversations != current.conversations ||
                  previous.sendMess != current.sendMess,
              builder: (context, state) {
                return ConversationGlobal(
                  listConversation: state.conversations,
                  currentUserId:
                      context.read<UserRepository>().getUser()?.id ?? 0,
                  conversationType: conversationType,
                  maxWidth: 430.width,
                );
              },
            ),
          ),
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: 24.width, vertical: 24.height),
            child: BottomInputGlobal(conversationType: conversationType),
          )
        ],
      ),
    );
  }
}
