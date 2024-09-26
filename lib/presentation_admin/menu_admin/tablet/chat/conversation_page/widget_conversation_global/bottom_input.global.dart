import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/presentation/chat/tablet_conversation_cubit/tablet_conversation_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_order_cubit/conversation_order_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_vtuber_cubit/conversation_vtuber_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/focus_node_cubit/focus_node_cubit.dart';

class BottomInputGlobal extends StatelessWidget {
  final ConversationType conversationType;
  final bool? isCustomer;
  final Function(String)? callbackSendText;
  const BottomInputGlobal(
      {super.key,
      required this.conversationType,
      this.isCustomer,
      this.callbackSendText});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56.height,
      child: TextFormField(
        onChanged: (text) {
          if (HardwareKeyboard.instance.isShiftPressed &&
              HardwareKeyboard.instance
                  .isPhysicalKeyPressed(PhysicalKeyboardKey.enter)) {
            _controllerInConversationType(
                    type: conversationType, context: context)
                .text = text;
            _controllerInConversationType(
                    type: conversationType, context: context)
                .selection = TextSelection.fromPosition(
              TextPosition(
                  offset: _controllerInConversationType(
                          type: conversationType, context: context)
                      .text
                      .length),
            );
          } else if (HardwareKeyboard.instance
              .isPhysicalKeyPressed(PhysicalKeyboardKey.enter)) {
            if (isCustomer ?? false) {
              callbackSendText?.call(text);
            } else {
              _sendMessage(context: context, type: conversationType);
              _retainFocus(context);
            }
          }
        },
        maxLines: null,
        controller: _controllerInConversationType(
            type: conversationType, context: context),
        focusNode: context.read<FocusNodeCubit>().focusNode1,
        canRequestFocus: true,
        style: MyTextStyle.weight500With(size: 14.height, lineHeight: 18.height)
            .copyWith(color: MyColor.neutral900),
        decoration: InputDecoration(
          hintText: StringContent.typeOrVoice.text,
          contentPadding: EdgeInsets.only(
            top: 28.height,
          ),
          hintStyle:
              MyTextStyle.weight500With(size: 14.height, lineHeight: 18.height)
                  .copyWith(color: MyColor.neutral400),
          filled: true,
          fillColor: Colors.white,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(56.height),
            borderSide: const BorderSide(
              color: MyColor.neutral400,
              width: 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(56.height),
            borderSide: const BorderSide(
              color: MyColor.neutral400,
              width: 1,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(56.height),
            borderSide: const BorderSide(
              color: MyColor.neutral400,
              width: 1,
            ),
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.all(16.height),
            child: WrapDisableMultiClick(
              onTap: () {
                checkMicrophonePermissionAndCallFunction(
                  hasPermission: () {
                    context.read<RecordInputGlobalCubit>().start();
                  },
                  noPermission: (e) {
                    context.showErrorDialog(
                      title: StringContent.errPermission.text,
                      content: e,
                    );
                  },
                );
              },
              child: SvgPicture.asset(
                AssetPath().icRecord,
                width: 24.height,
                height: 24.height,
              ),
            ),
          ),
          suffixIcon: WrapDisableMultiClick(
            onTap: () {
              if (isCustomer ?? false) {
                callbackSendText?.call(context
                    .read<TabletConversationCubit>()
                    .textController
                    .text);
              } else {
                _sendMessage(context: context, type: conversationType);
                _retainFocus(context);
              }
            },
            child: Padding(
              padding: EdgeInsets.all(8.height),
              child: SvgPicture.asset(
                AssetPath().icSendMess,
                width: 40.height,
                height: 40.height,
              ),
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
      break;
    case ConversationType.adminOrder:
      context.read<ConversationOrderCubit>().sendMessage();
      break;
    case ConversationType.adminOperation:
    // no case
    case ConversationType.adminKitchen:
    //no case
    case ConversationType.vtuberAdmin:
    //TODO add
    case ConversationType.customer:
      //#webC
      print('---_sendMessage customer ');
  }
}

void _retainFocus(BuildContext context) {
  // Đảm bảo yêu cầu focus lại ngay lập tức
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final focusNode = context.read<FocusNodeCubit>().focusNode1;
    focusNode.requestFocus();
  });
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
    case ConversationType.customer:
      //#webC
      return context.read<TabletConversationCubit>().textController;
  }
}
