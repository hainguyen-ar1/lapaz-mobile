import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class TagTableAvailable extends StatelessWidget {
  final String name;
  final bool isJoinRoom;
  const TagTableAvailable({super.key, required this.name, required this.isJoinRoom});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.height,
      width: 80.width,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color:isJoinRoom? MyColor.primary500 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isJoinRoom? null : Border.all(color: MyColor.neutral200)
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        name,
        style: MyTextStyle.weight500With(size: 14.height, lineHeight: 18.height)
            .copyWith(
          color:isJoinRoom? Colors.white : MyColor.neutral500,
        ),
      ),
    );
  }
}
