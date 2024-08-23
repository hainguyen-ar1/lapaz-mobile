import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/widget/bottom_action_call.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/widget/remote_video_call.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

class CallViewAdmin extends StatelessWidget {
  const CallViewAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          left: 24.width, top: 24.height, right: 24.width, bottom: 24.height),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.read<TabletAdminCubit>().nameTablet,
            style: MyTextStyle.weight500With(
                    size: 24.height, lineHeight: 28.height)
                .copyWith(color: MyColor.neutral900),
          ),
          SizedBox(
            height: 24.height,
          ),
          Container(
            width: 663.width,
            height: 483.height,
            child: const RemoteVideoCallAdmin(),
          ),
          const Spacer(),
          BottomActionCallAdmin(
             tabletId: context.read<TabletAdminCubit>().state.tabletSelectedId.toString(),
          )
        ],
      ),
    );
  }
}
