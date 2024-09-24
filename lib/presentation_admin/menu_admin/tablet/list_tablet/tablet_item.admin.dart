// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lapaz/const/component/loading/loading.cubit.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/admin/kind_noti.enum.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

import 'tablet.item.admin.cubit.dart';
import 'tablet.item.admin.cubit.state.dart';

class TabletItemsAdmin extends StatelessWidget {
  final String hasGuestTime;
  const TabletItemsAdmin({super.key, required this.hasGuestTime});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TabletItemAdminCubit, TabletItemAdminCubitState>(
      builder: (context, state) {
        return WrapDisableMultiClick(
          onTap: () {
            if (state.tabletItemAdmin.status == StatusUserFirebase.available) {
              return;
            }
            var selectIdTablet = state.tabletItemAdmin.id ?? 0;
            var seat = state.tabletItemAdmin.seat?.name ?? "";
            var zone = state.tabletItemAdmin.zone?.name ?? '';
            var roomName = '$seat-$zone';
            context
                .read<TabletAdminCubit>()
                .changeTablet(roomNameCustomer: roomName);
            context.read<TabletAdminCubit>().selectTablet(id: selectIdTablet);
            context.showLoadingDialog(callback: (dialog) async {
              context.read<TabletAdminCubit>().getRoomVtuber(
                    tabletId: selectIdTablet,
                    roomVtuber: (roomVtuber) {
                      dialog.pop();
                      context.read<TabletAdminCubit>().showChat(
                          roomVtuberId: roomVtuber,
                          roomSelectedId: selectIdTablet);
                    },
                    err: (err) {
                      dialog.pop();
                      context.showErrorDialog(
                          title: "Error", content: err.content ?? '');
                    },
                  );
            });
          },
          child: Container(
            height: 72.height,
            width: 234.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.height),
              border: Border.all(color: MyColor.neutral200),
              color:
                  state.tabletItemAdmin.status != StatusUserFirebase.available
                      ? Colors.white
                      : const Color(0xFFf8f8fc),
            ),
            child: Padding(
              padding: EdgeInsets.all(
                24.width,
              ),
              child: state.tabletItemAdmin.status !=
                      StatusUserFirebase.available
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 186.width,
                          height: state.tabletItemAdmin.hadGuestTime != null &&
                                  state.tabletItemAdmin.hadGuestTime != ""
                              ? 64.height
                              : 46.height,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned.fill(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          // '${StringContent.numTable.text} ${state.tabletItemAdmin.id}',
                                          state.tabletItemAdmin.seat?.name ??
                                              "",
                                          style: MyTextStyle.weight500With(
                                                  size: 18.height,
                                                  lineHeight: 24.height)
                                              .copyWith(
                                                  color: MyColor.neutral900),
                                        ),
                                        Text(
                                          '${StringContent.zoneWith.text} ${state.tabletItemAdmin.zone?.name ?? ''}',
                                          style: MyTextStyle.weight500With(
                                                  size: 12.height,
                                                  lineHeight: 18.height)
                                              .copyWith(
                                                  color: MyColor.neutral500),
                                        ),
                                        hasGuestTime != ""
                                            ? Text(
                                                hasGuestTime,
                                                style:
                                                    MyTextStyle.weight500With(
                                                            size: 12.height,
                                                            lineHeight:
                                                                18.height)
                                                        .copyWith(
                                                            color: MyColor
                                                                .neutral500),
                                              )
                                            : const SizedBox.shrink(),
                                        // state.tabletItemAdmin.hadGuestTime !=
                                        //         null &&
                                        //     state.tabletItemAdmin
                                        //             .hadGuestTime !=
                                        //         ""
                                        // ? Text(
                                        //     state.tabletItemAdmin
                                        //             .hadGuestTime ??
                                        //         "",
                                        //     style:
                                        //         MyTextStyle.weight500With(
                                        //                 size: 12.height,
                                        //                 lineHeight:
                                        //                     18.height)
                                        //             .copyWith(
                                        //                 color: MyColor
                                        //                     .neutral500),
                                        //   )
                                        // : const SizedBox.shrink(),
                                      ],
                                    ),
                                    state.tabletItemAdmin
                                                .lastNotificationKind !=
                                            null
                                        ? WrapDisableMultiClick(
                                            onTap: () async {
                                              context
                                                  .read<LoadingCubit>()
                                                  .makeLoading(seconds: 5);
                                              await context
                                                  .read<TabletItemAdminCubit>()
                                                  .acceptNotification();
                                              context
                                                  .read<LoadingCubit>()
                                                  .makeNoneLoading();
                                            },
                                            child: SizedBox(
                                              height: 40.height,
                                              width: 40.height,
                                              child: state.tabletItemAdmin
                                                  .lastNotificationKind?.icon,
                                            ),
                                          )
                                        : const SizedBox.shrink()
                                  ],
                                ),
                              ),
                              Positioned(
                                top: -15.height,
                                right: -15.width,
                                child: state.tabletItemAdmin.waitPayment == true
                                    ? Image.asset(
                                        AssetPath().iconWaitingPayment,
                                        width: 16.height,
                                        color: Colors.red)
                                    : const SizedBox.shrink(),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 3.height,
                        ),
                        Container(
                          width: 186.width,
                          height: 1.height,
                          color: MyColor.neutral100,
                        ),
                        SizedBox(
                          height: 24.height,
                        ),
                        SingleChildScrollView(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: (state.notifications.isNotEmpty)
                                  ? state.notifications
                                      .map((e) => LineNoti(
                                          content:
                                              "${timeAgo(e.notifiedAt ?? "")} ${e.content ?? ''}"))
                                      .toList()
                                  : []
                              // : const SizedBox(),
                              ),
                        )
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${StringContent.numTable.text} ${state.tabletItemAdmin.id}',
                          style: MyTextStyle.weight500With(
                                  size: 18.height, lineHeight: 24.height)
                              .copyWith(color: MyColor.neutral900),
                        ),
                        Text(
                          '${StringContent.zoneWith.text} ${state.tabletItemAdmin.zone?.name ?? ''}',
                          style: MyTextStyle.weight500With(
                                  size: 12.height, lineHeight: 18.height)
                              .copyWith(color: MyColor.neutral500),
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}

class LineNoti extends StatelessWidget {
  final String content;
  const LineNoti({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.height),
      child: Row(
        children: [
          SvgPicture.asset(AssetPath().icRollTime),
          const SizedBox(
            width: 8,
          ),
          Text(
            content,
            style: MyTextStyle.weight400With(
                    size: 16.height, lineHeight: 20.height)
                .copyWith(color: MyColor.neutral500),
          )
        ],
      ),
    );
  }
}

String timeAgo(String dateTimeString) {
  try {
    DateTime dateTime = DateTime.parse(dateTimeString).toLocal();

    DateTime now = DateTime.now();

    Duration difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return "数秒前";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes}分前";
    } else if (difference.inHours < 24) {
      return "${difference.inHours}時間前";
    } else if (difference.inDays < 7) {
      return "${difference.inDays}日前";
    } else {
      return DateFormat('yyyy/MM/dd').format(dateTime);
    }
  } catch (e) {
    return "";
  }
}
