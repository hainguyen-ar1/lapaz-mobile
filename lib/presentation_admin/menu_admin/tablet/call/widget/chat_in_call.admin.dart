import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_order.page.dart';

class ConversationInCallAdmin extends StatelessWidget {
  const ConversationInCallAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return ConversationOrderPage(
      roomOrder: 2,
      maxWidth: 234.width,
    );
  }
}
