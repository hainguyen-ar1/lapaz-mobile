import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

class ChatAdmin extends StatelessWidget {
  const ChatAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [ManagerChat(), ConversationAdmin()],
    );
  }
}
