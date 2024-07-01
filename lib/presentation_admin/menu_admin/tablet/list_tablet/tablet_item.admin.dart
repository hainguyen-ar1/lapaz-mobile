import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';
import 'package:lapaz/data/model/admin/kind_noti.enum.dart';

class TabletItemsAdmin extends StatelessWidget {
  final TabletItemAdmin tabletItemAdmin;
  const TabletItemsAdmin({super.key, required this.tabletItemAdmin});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72.height,
      width: 234.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.height),
        border: Border.all(color: MyColor.neutral200),
      ),
      child: Padding(
        padding: EdgeInsets.only(left: 24.width, top: 24.height),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                right: 24.width,
              ),
              child: SizedBox(
                width: 186.width,
                height: 46.height,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${StringContent.numTable.text} ${tabletItemAdmin.id}',
                          style: MyTextStyle.weight500With(
                                  size: 18.height, lineHeight: 24.height)
                              .copyWith(color: MyColor.neutral900),
                        ),
                        Text(
                          '${StringContent.zoneWith.text} ${tabletItemAdmin.zone?.name ?? ''}',
                          style: MyTextStyle.weight500With(
                                  size: 12.height, lineHeight: 18.height)
                              .copyWith(color: MyColor.neutral500),
                        ),
                      ],
                    ),
                    tabletItemAdmin.lastNotificationKind?.icon ??
                        SizedBox(
                          height: 40.height,
                          width: 40.height,
                        )
                  ],
                ),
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
            Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: (tabletItemAdmin.notifications != null &&
                        tabletItemAdmin.notifications!.isNotEmpty)
                    ? tabletItemAdmin.notifications!
                        .map((e) => LineNoti(content: e.content ?? ''))
                        .toList()
                    : [const SizedBox()]
                // : const SizedBox(),
                )
          ],
        ),
      ),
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
