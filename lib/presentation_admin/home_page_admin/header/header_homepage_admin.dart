import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation_admin/home_page_admin/header/header_tablet.action.dart';
import 'package:lapaz/presentation_admin/home_page_admin/icon_menu_admin.dart';
import 'package:lapaz/presentation_admin/home_page_admin/menu_admin_cubit/menu_admin_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

class HeaderHomePageAdmin extends StatelessWidget {
  const HeaderHomePageAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72.height,
      width: double.infinity,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: MyColor.neutral100))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 72.height,
            width: 76.width,
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: MyColor.neutral100,
                ),
              ),
            ),
            child: Image.asset(
              AssetPath().logoLapaz,
              // height: 24.height,
              // width: 39.width,
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: 24.width, top: 24.height, bottom: 24.height),
                  child: BlocBuilder<MenuAdminCubit, MenuAdminState>(
                    buildWhen: (previous, current) =>
                        previous.typeSelected != current.typeSelected,
                    builder: (context, state) {
                      return headerActionByType(type: state.typeSelected);
                    },
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                const Text('Admin Home Page'),
                GestureDetector(
                  onTap: () {
                    context.read<AuthenticationRepository>().logOut();
                  },
                  child: const Text('LOGOUT'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 16, right: 24),
            child: SizedBox(
                height: 40.0.toSizeHeight,
                width: 60.0.toSizeWidth,
                child: Image.asset(
                  AssetPath().avatarCall,
                )),
          ),
        ],
      ),
    );
  }
}

Widget headerActionByType({required IconLeftMenuAdminType type}) {
  switch (type) {
    case IconLeftMenuAdminType.tablet:
      return BlocBuilder<TabletAdminCubit, TabletAdminState>(
        buildWhen: (previous, current) =>
            previous.screenShow != current.screenShow,
        builder: (context, state) {
          return HeaderTabletAction(screenShow: state.screenShow);
        },
      );
    case IconLeftMenuAdminType.speaker:
      return Text(type.title,
          style: MyTextStyle.weight500With(
              size: 20.height, lineHeight: 24.height));
    case IconLeftMenuAdminType.zone:
      return Text(type.title,
          style: MyTextStyle.weight500With(
              size: 20.height, lineHeight: 24.height));
    case IconLeftMenuAdminType.device:
      return Text(type.title,
          style: MyTextStyle.weight500With(
              size: 20.height, lineHeight: 24.height));
    case IconLeftMenuAdminType.product:
      return Text(type.title,
          style: MyTextStyle.weight500With(
              size: 20.height, lineHeight: 24.height));
    case IconLeftMenuAdminType.order:
      return Text(type.title,
          style: MyTextStyle.weight500With(
              size: 20.height, lineHeight: 24.height));
    case IconLeftMenuAdminType.vtuber:
      return Text(type.title,
          style: MyTextStyle.weight500With(
              size: 20.height, lineHeight: 24.height));
    case IconLeftMenuAdminType.background:
      return Text(type.title,
          style: MyTextStyle.weight500With(
              size: 20.height, lineHeight: 24.height));
  }
}
