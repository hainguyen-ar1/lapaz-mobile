import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation/chat/widget_conversation/bottom_input.dart';
import 'package:lapaz/presentation/chat/view_conversation_tablet.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';

class MessagePopup extends StatelessWidget {
  const MessagePopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 444,
          height: 40,
          decoration: const BoxDecoration(
              color: MyColor.primary500,
              borderRadius: BorderRadiusDirectional.only(
                  topStart: Radius.circular(16), topEnd: Radius.circular(16))),
          child: Row(
            children: [
              const SizedBox(
                width: 24,
              ),
              SvgPicture.asset(AssetPath().icMess),
              const SizedBox(
                width: 8,
              ),
              Text(
                StringContent.chat.text,
                style: MyTextStyle.weight500With(size: 20, lineHeight: 24 / 20)
                    .copyWith(color: Colors.white),
              ),
              const Spacer(),
              GestureDetector(
                  onTap: () => context.read<NavbarCubit>().closeMessage(),
                  child:
                      const Icon(Icons.close, color: Colors.white, size: 24)),
              const SizedBox(
                width: 24,
              )
            ],
          ),
        ),
        Expanded(
          child: Container(
            // height: SizeConst.sizeHeight(context: context) - 205,
            width: 444,
            decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.35),
                borderRadius: const BorderRadiusDirectional.only(
                    bottomStart: Radius.circular(16),
                    bottomEnd: Radius.circular(16))),
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 24.0.toSizeWidth,
                        right: 24.0.toSizeWidth,
                        top: 4.0.toSizeHeight,),
                    child: ConversationTablet(
                      currentUserId:
                          context.read<UserRepository>().getUser()?.id ?? 0,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                      left: 24.0.toSizeWidth,
                      right: 24.0.toSizeWidth,
                      top: 16.0.toSizeHeight,
                      bottom: 24.0.toSizeHeight),
                  child: BottomInputTablet(),
                )
              ],
            ),
          ),
        ),

        // const BottomInputTablet()
      ],
    );
  }
}
