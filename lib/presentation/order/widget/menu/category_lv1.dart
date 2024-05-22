import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class CategoryLv1 extends StatelessWidget {
  const CategoryLv1({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 20,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: MyColor.secondary500,
              border: Border(
                bottom: BorderSide(color: MyColor.neutral100),
              ),
            ),
            height: 67,
            child: Center(
              child: Text(
                'ごはんと麺',
                style: MyTextStyle.weight500With(size: 16, lineHeight: 20 / 16),
              ),
            ),
          );
        },
      ),
    );
  }
}
