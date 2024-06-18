import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';

class ConversationOperationPage extends StatelessWidget {
  final ConversationType conversationType = ConversationType.adminOperation;
  final int roomOperation;
  const ConversationOperationPage({super.key, required this.roomOperation});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: MyColor.bgrOperationChat,
      child: (roomOperation == 0)
          ? const CircularProgressIndicator()
          : Text('conversation operation page $roomOperation'),
    );
  }
}
