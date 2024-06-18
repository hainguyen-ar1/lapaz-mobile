import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_order_cubit/conversation_order_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_vtuber_cubit/conversation_vtuber_cubit.dart';

class BottomInputGlobal extends StatelessWidget {
  final ConversationType conversationType;
  const BottomInputGlobal({super.key, required this.conversationType});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controllerInConversationType(
          type: conversationType, context: context),
      decoration: InputDecoration(
        hintText: StringContent.typeOrVoice.text,
        hintStyle: MyTextStyle.weight500With(size: 14, lineHeight: 18)
            .copyWith(color: MyColor.neutral400),
        filled: true,
        fillColor: Colors.white,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(1000),
          borderSide: const BorderSide(
            color: MyColor.neutral400,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(1000),
          borderSide: const BorderSide(
            color: MyColor.neutral400,
            width: 1,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(1000),
          borderSide: const BorderSide(
            color: MyColor.neutral400,
            width: 1,
          ),
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(16),
          child: SvgPicture.asset(
            AssetPath().icRecord,
            width: 24,
            height: 24,
          ),
        ),
        suffixIcon: WrapDisableMultiClick(
          onTap: () {
            _sendMessage(context: context, type: conversationType);
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SvgPicture.asset(
              AssetPath().icSendMess,
              width: 40,
              height: 40,
            ),
          ),
        ),
      ),
    );
  }
}

void _sendMessage(
    {required BuildContext context, required ConversationType type}) {
  switch (type) {
    case ConversationType.adminVtuber:
      context.read<ConversationVtuberCubit>().sendMessage();
    case ConversationType.adminOrder:
      context.read<ConversationOrderCubit>().sendMessage();
    case ConversationType.adminOperation:
    // no case
    case ConversationType.adminKitchen:
    //no case
    case ConversationType.vtuberAdmin:
    //TODO add
  }
}

TextEditingController _controllerInConversationType(
    {required ConversationType type, required BuildContext context}) {
  switch (type) {
    case ConversationType.adminVtuber:
      return context.read<ConversationVtuberCubit>().textController;
    case ConversationType.adminOrder:
      return context.read<ConversationOrderCubit>().textController;
    case ConversationType.adminOperation:
      return TextEditingController();
    case ConversationType.adminKitchen:
      return TextEditingController();
    case ConversationType.vtuberAdmin:
      return TextEditingController();
  }
}
