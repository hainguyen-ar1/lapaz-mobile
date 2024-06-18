import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';

class ConversationKitchenPage extends StatelessWidget {
  final ConversationType conversationType = ConversationType.adminKitchen;
  final int roomKitchen;
  const ConversationKitchenPage({super.key, required this.roomKitchen});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: MyColor.bgrKitchenChat,
      child: (roomKitchen == 0)
          ? const CircularProgressIndicator()
          : Text('conversation kitchen page $roomKitchen'),
    );
  }
}
