import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/admin/get_list_tablet.admin.res.dart';

class ItemChatKitchen extends StatelessWidget {
  final TabletItemAdmin item;
  const ItemChatKitchen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    var name = '${item.numberOfZone}-${item.zone?.name}';
    var title =
        '${StringContent.numTable.text} $name, ${StringContent.manager.jp}';
    return Padding(
      padding: EdgeInsets.only(top: 16.height),
      child: Container(
        width: 352.width,
        height: 48.height,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: MyTextStyle.weight500With(
                            size: 16.height, lineHeight: 20.height)
                        .copyWith(color: Colors.black),
                  ),
                  Text(
                    StringContent.managerLastSend.text,
                    overflow: TextOverflow.ellipsis,
                    style: MyTextStyle.weight400With(
                            size: 16.height, lineHeight: 20.height)
                        .copyWith(color: MyColor.neutral500),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 48.height,
              width: 40.width,
              child: Stack(children: [
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    height: 24.height,
                    width: 24.height,
                    decoration: const BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.all(Radius.circular(30))
                        // shape: BoxShape.circle,
                        ),
                    child: Center(
                      child: Text(
                        StringContent.vtuber.text,
                        style: MyTextStyle.weight700With(
                                size: 14.height, lineHeight: 20.height)
                            .copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ]),
            )
          ],
        ),
      ),
    );
  }
}
