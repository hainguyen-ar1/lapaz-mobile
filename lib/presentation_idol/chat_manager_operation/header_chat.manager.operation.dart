import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/order/widget/menu/header_menu.dart';
import 'package:lapaz/presentation_idol/call_idol/manager_idol_cubit/manager_idol_cubit.dart';

class HeaderChatManagerOperation extends StatelessWidget {
  const HeaderChatManagerOperation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72.height,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: MyColor.neutral100,
            width: 1.height,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.width),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              StringContent.connectAdmin.text,
              style: MyTextStyle.weight500With(
                      size: 20.height, lineHeight: 24.height)
                  .copyWith(color: MyColor.neutral900),
            ),
            SizedBox(
              width: 16.width,
            ),
            WrapDisableMultiClick(
              onTap: () {
                context.read<ManagerIdolCubit>().changeShowChat();
              },
              child: const TimeCallWidget(),
            )
          ],
        ),
      ),
    );
  }
}
