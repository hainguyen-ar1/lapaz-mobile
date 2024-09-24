import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/assets/image.asset.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.asset.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/room_type.enum.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation_admin/home_page_admin/header/header_tablet.action.dart';
import 'package:lapaz/presentation_admin/home_page_admin/icon_menu_admin.dart';
import 'package:lapaz/presentation_admin/home_page_admin/menu_admin_cubit/menu_admin_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';
import 'package:lapaz/data/const/storage.dart'
    if (dart.library.html) 'package:lapaz/data/const/web_storage.dart'
    if (dart.library.io) 'package:lapaz/data/const/storage.dart' as storage;

class HeaderHomePageAdmin extends StatelessWidget {
  const HeaderHomePageAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      width: double.infinity,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: MyColor.neutral100))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 72,
            width: 72,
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
                  padding: const EdgeInsets.only(left: 24, top: 24, bottom: 24),
                  child: BlocBuilder<MenuAdminCubit, MenuAdminState>(
                    buildWhen: (previous, current) =>
                        previous.typeSelected != current.typeSelected,
                    builder: (context, state) {
                      return headerActionByType(type: state.typeSelected);
                    },
                  ),
                ),
                const Spacer(),
                BlocBuilder<TabletAdminCubit, TabletAdminState>(
                  buildWhen: (previous, current) =>
                      previous.roomType != current.roomType ||
                      previous.roomNameCustomer != current.roomNameCustomer,
                  builder: (context, state) {
                    return Text(
                        state.roomType == RoomTypeEnum.chatCustomer
                            ? context
                                .read<TabletAdminCubit>()
                                .state
                                .roomNameCustomer
                            : state.roomType.titleRoomChat,
                        style: MyTextStyle.weight500With(
                            size: 20.height, lineHeight: 24.height));
                  },
                ),
                const Spacer(),
              ],
            ),
          ),
          const AvatarHeader(),
        ],
      ),
    );
  }
}

class AvatarHeader extends StatelessWidget {
  const AvatarHeader({super.key});

  @override
  Widget build(BuildContext context) {
    var loginId = storage.getUserLogin() ?? '';
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 16, right: 24),
      child: SizedBox(
          height: 40,
          width: 60,
          child: WrapDisableMultiClick(
            onTap: () {
              showDialog(
                  barrierColor: Colors.transparent,
                  context: context,
                  builder: (context) => Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const SizedBox(height: 66),
                          Material(
                            textStyle:
                                const TextStyle(fontFamily: 'NotoSansJP'),
                            color: Colors.transparent,
                            child: Column(
                              children: [
                                Container(
                                  width: 240,
                                  height: 130,
                                  margin: const EdgeInsets.only(right: 24),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 12,
                                        offset: const Offset(
                                            0, 0), // Shadow position
                                      ),
                                    ],
                                  ),
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Positioned(
                                        top: -10,
                                        right: 30,
                                        child: Image.asset(
                                            MyImageAsset.imageTriangle,
                                            width: 18,
                                            height: 18),
                                      ),
                                      Positioned.fill(
                                          child: Column(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(16),
                                            decoration: const BoxDecoration(
                                                border: Border(
                                                    bottom: BorderSide(
                                                        color: MyColor
                                                            .neutral100))),
                                            child: Row(
                                              children: [
                                                Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                            right: 16),
                                                    width: 40,
                                                    height: 40,
                                                    decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          image: AssetImage(
                                                              AssetPath()
                                                                  .avatarCall),
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20),
                                                        border: Border.all(
                                                            color: MyColor
                                                                .neutral100))),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text("さくらさん",
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: MyTextStyle
                                                            .weight500With(
                                                                size: 16,
                                                                lineHeight:
                                                                    20)),
                                                    Text(loginId,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: MyTextStyle.body1
                                                            .copyWith(
                                                                fontSize: 14,
                                                                color: MyColor
                                                                    .neutral500,
                                                                height:
                                                                    20 / 14))
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                          WrapDisableMultiClick(
                                            onTap: () {
                                              context.showDialogAcceptOrNot(
                                                title:
                                                    StringContent.logout.text,
                                                content: StringContent
                                                    .confirmLogout.text,
                                                buttonContent:
                                                    MyString.settingsLogout,
                                                buttonCancel:
                                                    StringContent.cancel.text,
                                                onClick: () {
                                                  context
                                                      .read<
                                                          AuthenticationRepository>()
                                                      .logOut();
                                                },
                                                onCancel: () {},
                                              );
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.all(16),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(MyString.settingsLogout,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: MyTextStyle
                                                          .weight500With(
                                                              size: 16,
                                                              lineHeight: 20)),
                                                  SvgPicture.asset(
                                                    AssetPath().icLogout,
                                                    width: 24,
                                                    height: 24,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                      ))
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ));
            },
            child: Row(
              children: [
                Image.asset(
                  AssetPath().avatarCall,
                  width: 40,
                ),
                const Icon(Icons.keyboard_arrow_down, size: 12)
              ],
            ),
          )),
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
