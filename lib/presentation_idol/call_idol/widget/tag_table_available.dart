import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class TagTableAvailable extends StatelessWidget {
  const TagTableAvailable({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.0.toSizeHeight,
      width: 80,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: MyColor.primary500,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        '端末1-B',
        style: MyTextStyle.weight500With(
                size: 14.0.toSizeHeight, lineHeight: 18.0.toSizeHeight)
            .copyWith(
          color: Colors.white,
        ),
      ),
    );
  }
}
