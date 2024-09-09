import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/extra_route/idol_call_extra.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';
import 'package:lapaz/presentation_idol/switch_table/switch_table_cubit/switch_table_cubit.dart';
import 'package:lapaz/router/router.path.dart';

class TableItem extends StatelessWidget {
  final StatusUserFirebase status;
  final int tableId;
  final String tableName;
  final String hadGuestTime;
  const TableItem(
      {super.key,
      required this.status,
      required this.tableId,
      required this.tableName,
      required this.hadGuestTime});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150.height,
      width: 150.width,
      decoration: BoxDecoration(
        color: status.colorBgrTableItem,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              tableName,
              style: MyTextStyle.weight500With(
                  size: 20.height, lineHeight: 24.height),
            ),
            SizedBox(
              height: 16.height,
            ),
            (status == StatusUserFirebase.waiting ||
                    status == StatusUserFirebase.surving)
                // true
                ? WrapDisableMultiClick(
                    onTap: () {
                      // if (true) {
                      if (status == StatusUserFirebase.waiting) {
                        checkMicrophonePermissionAndCallFunction(
                            hasPermission: () {
                          context.showLoadingDialog(callback: (loading) async {
                            context.read<SwitchTableCubit>().checkJoinCall(
                                onSuccess: (channelName, agoraToken) {
                                  var zoneId =
                                      context.read<SwitchTableCubit>().zoneId;

                                  // var tabletExtra =
                                  //     ListTabletExtra(data: listTablet);

                                  var extra = IdolCallExtra(
                                      channelName: channelName,
                                      agoraToken: agoraToken,
                                      tabletId: tableId,
                                      tabletName: tableName);
                                  String encodedToken =
                                      Uri.encodeComponent(agoraToken);
                                  loading.pop();
                                  context.push(
                                    '${MainRouterPath.routerIdolCallPage}?extra=${extra.toJson()}&agoraToken=$encodedToken&zone=$zoneId',
                                  );
                                },
                                onErr: (errMessage) {
                                  loading.pop();
                                  context
                                      .read<ErrorCubit>()
                                      .showDialog(messageErr: errMessage);
                                },
                                tabletId: '$tableId');
                          });
                        }, noPermission: (noPermission) {
                          context.showErrorDialog(
                              title: StringContent.errPermission.text,
                              content: noPermission);
                        });
                      }
                    },
                    child: Container(
                      height: 34.height,
                      width: 80.width,
                      decoration: BoxDecoration(
                        color: status == StatusUserFirebase.waiting
                            ? MyColor.primary500
                            : status == StatusUserFirebase.surving
                                ? MyColor.neutral400
                                : Colors.transparent,
                        borderRadius: BorderRadius.circular(1000),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          status.textButtonTable,
                          style: MyTextStyle.weight400With(
                                  size: 14.height, lineHeight: 18.height)
                              .copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  )
                : SizedBox(
                    height: 34.height,
                  ),
            status != StatusUserFirebase.available
                ? Text(
                    hadGuestTime,
                    style: MyTextStyle.body1
                        .copyWith(fontSize: 16, color: MyColor.neutral500),
                  )
                : const SizedBox.shrink()
          ],
        ),
      ),
    );
  }
}
