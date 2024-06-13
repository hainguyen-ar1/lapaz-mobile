import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation_idol/chat/idol_conversation_cubit/idol_conversation_cubit.dart';

class IdolBottomInput extends StatelessWidget {
  const IdolBottomInput({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: context.read<IdolConversationCubit>().textController,
      decoration: InputDecoration(
        hintText: '文字を入力またはボイスチャットする',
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
            // print('send message');
            context.read<IdolConversationCubit>().sendMessage();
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
