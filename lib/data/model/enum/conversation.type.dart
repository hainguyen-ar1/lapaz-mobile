import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';

enum ConversationType {
  adminVtuber,
  adminOrder,
  adminOperation,
  adminKitchen,
  vtuberAdmin
}

extension ValueOnConversationType on ConversationType {
  ColorConversationType getColor() {
    switch (this) {
      case ConversationType.adminVtuber:
        return ColorConversationType(
            ownerText: Colors.white,
            ownerBackground: const Color(0xFFF28DA8),
            otherText: Colors.black,
            otherBackground: Colors.white);
      case ConversationType.adminOrder:
        return ColorConversationType(
            ownerText: Colors.white,
            ownerBackground: MyColor.primary500,
            otherText: Colors.black,
            otherBackground: Colors.white);
      case ConversationType.adminOperation:
        return ColorConversationType(
            ownerText: Colors.white,
            ownerBackground: MyColor.secondary500,
            otherText: MyColor.secondary500,
            otherBackground: Colors.white);
      case ConversationType.adminKitchen:
        return ColorConversationType(
            ownerText: Colors.white,
            ownerBackground: const Color(0xFF2274A5),
            otherText: const Color(0xFF2274A5),
            otherBackground: Colors.white);
      case ConversationType.vtuberAdmin:
        return ColorConversationType(
            ownerText: Colors.black,
            ownerBackground: Colors.white,
            otherText: Colors.white,
            otherBackground: const Color(0xFFF28DA8));
    }
  }
}

class ColorConversationType {
  final Color ownerText;
  final Color ownerBackground;
  final Color otherText;
  final Color otherBackground;

  ColorConversationType(
      {required this.ownerText,
      required this.ownerBackground,
      required this.otherText,
      required this.otherBackground});
}
