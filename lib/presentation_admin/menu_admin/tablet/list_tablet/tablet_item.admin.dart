import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';

class TabletItemsAdmin extends StatelessWidget {
  const TabletItemsAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 218.height,
      width: 234.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.height),
        border: Border.all(color: MyColor.neutral200),
      ),
      child: Text("data"),
    );
  }
}
