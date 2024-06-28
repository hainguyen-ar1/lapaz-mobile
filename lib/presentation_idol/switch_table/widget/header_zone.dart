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
            width: 245.width,
            height: 42.height,
            child: Align(
                alignment: Alignment.center,
                child: Text(
                  zoneName,
                  style: MyTextStyle.weight500With(
                          size: 16.height, lineHeight: 20.height)
                      .copyWith(
                          color: isSelected
                              ? MyColor.primary500
                              : MyColor.neutral300),
                ))),
        Container(
          height: 2.height,
          width: 245.width,
          color: isSelected ? MyColor.primary500 : MyColor.neutral300,
        )
      ],
    );
  }
}
