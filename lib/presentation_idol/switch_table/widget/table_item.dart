import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/firebase/status_user.enum.dart';

// enum TableItemStatus { notAvailable, waiting, disable }

///notAvailable: in a room , waiting: available join room , disable: no active

class TableItem extends StatelessWidget {
  final StatusUserFirebase status;
  final int tableId;
  final String tableName;
  const TableItem(
      {super.key,
      required this.status,
      required this.tableId,
      required this.tableName});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150.0.toSizeHeight,
      width: 150.0.toSizeWidth,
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
              style: MyTextStyle.weight500With(size: 20, lineHeight: 24),
            ),
            SizedBox(
              height: 16.0.toSizeHeight,
            ),
            (status == StatusUserFirebase.waiting ||
                    status == StatusUserFirebase.surving)
                ? Container(
                    height: 34.0.toSizeHeight,
                    width: 80.0.toSizeWidth,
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
                        style:
                            MyTextStyle.weight400With(size: 14, lineHeight: 18)
                                .copyWith(color: Colors.white),
                      ),
                    ),
                  )
                : const SizedBox(
                    height: 34,
                  )
          ],
        ),
      ),
    );
  }
}
