import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class ItemCategory2 extends StatelessWidget {
  final bool isSeleted;
  final String name;
  const ItemCategory2({super.key, required this.isSeleted, required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isSeleted ? MyColor.secondary700 : Colors.white,
          borderRadius: const BorderRadius.all(
            Radius.circular(12),
          ),
          border: Border.all(
            color: MyColor.neutral200,
          ),
        ),
        child: Center(
          child: Text(
            "豚肉",
            style: MyTextStyle.weight500With(size: 14, lineHeight: 18 / 14)
                .copyWith(
              color: isSeleted ? Colors.white : MyColor.neutral500,
            ),
          ),
        ),
      ),
    );
  }
}
