import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';

class SimpButtonWithChild extends StatelessWidget {
  final Widget child;
  final TypeSimpButton type;
  final double width;
  final double height;
  final double? borderRadius;
  final Function()? onTap;
  const SimpButtonWithChild(
      {super.key,
      required this.child,
      required this.type,
      required this.height,
      required this.width,
      this.onTap,
      this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
      onTap: onTap ?? () {},
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: type.color,
          border: Border.all(color: type.borderColor, width: 3),
          borderRadius: BorderRadius.circular(borderRadius ?? 16),
        ),
        child: child,
      ),
    );
  }
}
