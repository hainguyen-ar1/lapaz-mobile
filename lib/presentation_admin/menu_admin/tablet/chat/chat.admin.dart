import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat.dart';

class ChatAdmin extends StatelessWidget {
  const ChatAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 672.height,
      child: const Row(
        children: [
          ManagerChat(),
          ConversationAdmin(),
        ],
      ),
    );
  }
}
