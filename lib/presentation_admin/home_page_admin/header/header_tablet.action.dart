import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation_admin/home_page_admin/encall_outside_cubit/endcall_outside_cubit.dart';
import 'package:lapaz/presentation_admin/home_page_admin/icon_menu_admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/call_admin_cubit/call_admin_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol_cubit/call_idol_cubit.dart';

class HeaderTabletAction extends StatelessWidget {
  final TabletAdminScreenShow screenShow;
  const HeaderTabletAction({super.key, required this.screenShow});

  @override
  Widget build(BuildContext context) {
    return switch (screenShow) {
      TabletAdminScreenShow.listTablet => Text(
          IconLeftMenuAdminType.tablet.title,
          style: MyTextStyle.weight500With(size: 20, lineHeight: 24)),
      TabletAdminScreenShow.chat => headerBackButton(
          context: context,
          onTap: () {
            context.read<TabletAdminCubit>().showListTablet();
          }),
      TabletAdminScreenShow.call => headerBackButton(
          context: context,
          onTap: () {
            //Another exception was thrown: Error: Could not find the correct Provider<CallAdminCubit> above this HeaderTabletAction Widget
            // context
            //     .read<CallIdolCubit>()
            //     .endCall(onSuccess: () {}, onError: (onError) {});
            context.read<EndcallOutsideCubit>().endCallOutside();
            // context.read<CallAdminCubit>().endCall(onSuccess: (onSuccess) {
            //   context.read<TabletAdminCubit>().showListTablet();
            // }, onError: (onError) {
            //   context.showErrorDialog(title: 'error', content: onError);
            // });

            // context.read<TabletAdminCubit>().showChat(
            //     roomVtuberId: context.read<TabletAdminCubit>().state.roomVtuber,
            //     roomSelectedId:
            //         context.read<TabletAdminCubit>().state.tabletSelectedId);
          }),
    };
  }
}

Widget headerBackButton(
    {required BuildContext context, required Function onTap}) {
  return WrapDisableMultiClick(
    onTap: () {
      onTap();
    },
    child: SizedBox(
      width: 68.width,
      height: 24.height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(AssetPath().icBack,
              width: 24.width, height: 24.height),
          Text(
            StringContent.back.text,
            style: MyTextStyle.weight500With(size: 20, lineHeight: 24),
          )
        ],
      ),
    ),
  );
}
