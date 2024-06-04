import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class HeaderZone extends StatelessWidget {
  final bool isSelected;
  final String zoneName;
  const HeaderZone(
      {super.key, required this.isSelected, required this.zoneName});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
            width: 245.0.toSizeWidth,
            height: 42,
            child: Align(
                alignment: Alignment.center,
                child: Text(
                  zoneName,
                  style: MyTextStyle.weight500With(size: 16, lineHeight: 20)
                      .copyWith(
                          color: isSelected
                              ? MyColor.primary500
                              : MyColor.neutral300),
                ))),
        Container(
          height: 2,
          width: 245.0.toSizeWidth,
          color: isSelected ? MyColor.primary500 : MyColor.neutral300,
        )
      ],
    );
  }
}
