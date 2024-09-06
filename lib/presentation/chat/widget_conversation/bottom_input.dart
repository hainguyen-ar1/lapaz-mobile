import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/chat/record_tablet_cubit/record_tablet_cubit.dart';
import 'package:lapaz/presentation/chat/tablet_conversation_cubit/tablet_conversation_cubit.dart';

class BottomInputTablet extends StatelessWidget {
  const BottomInputTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 396.width,
      child: TextFormField(
        keyboardType: TextInputType.multiline,
        maxLines: 4,
        minLines: 1,
        controller: context.read<TabletConversationCubit>().textController,
        decoration: InputDecoration(
          hintText: '文字を入力またはボイスチャットする',
          hintStyle:
              MyTextStyle.weight500With(size: 14.height, lineHeight: 14.height)
                  .copyWith(color: MyColor.neutral400),
          filled: true,
          fillColor: Colors.white,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(
              color: MyColor.neutral400,
              width: 1,
            ),
          ),
          contentPadding: EdgeInsets.only(
              left: 16.width,
              right: 16.width,
              top: 12.height,
              bottom: 12.height),
          isCollapsed: true,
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
          prefixIcon: WrapDisableMultiClick(
            onTap: () {
              context.read<RecordTabletCubit>().startRecord();
            },
            child: Container(
              width: 56.width,
              height: 56.height,
              color: Colors.transparent,
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.only(
                  left: 16.width, top: 16.height, bottom: 16.height),
              child: SvgPicture.asset(
                AssetPath().icRecord,
                width: 24.width,
                height: 24.height,
              ),
            ),
          ),
          suffixIcon: WrapDisableMultiClick(
            onTap: () {
              // print('send message');
              context.read<TabletConversationCubit>().sendMessage();
            },
            child: Container(
              width: 56.width,
              height: 56.height,
              color: Colors.transparent,
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(
                  right: 8.width, top: 8.height, bottom: 8.height),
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
