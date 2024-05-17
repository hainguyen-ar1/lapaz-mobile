import 'package:flutter/material.dart';

class WrapDisableMultiClick extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;
  const WrapDisableMultiClick(
      {super.key, required this.onTap, required this.child});

  @override
  State<WrapDisableMultiClick> createState() => _WrapDisableMultiClickState();
}

class _WrapDisableMultiClickState extends State<WrapDisableMultiClick> {
  @override
  Widget build(BuildContext context) {
    var isClick = false;
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        if (!isClick) {
          widget.onTap();
          isClick = true;
          Future.delayed(const Duration(milliseconds: 1000), () {
            isClick = false;
          });
        }
      },
      child: widget.child,
    );
  }
}
