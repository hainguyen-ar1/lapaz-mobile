import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';

enum TypeButtonManagerChat { report, interrupt, ringKitchen }

extension ValueOfTypeButtonAdmin on TypeButtonManagerChat {
  Color get borderColor {
    switch (this) {
      case TypeButtonManagerChat.interrupt:
        return MyColor.error300;
      case TypeButtonManagerChat.ringKitchen:
        return MyColor.teriary300;
      case TypeButtonManagerChat.report:
        return MyColor.primary300;
    }
  }

  Color get color {
    switch (this) {
      case TypeButtonManagerChat.interrupt:
        return MyColor.error500;
      case TypeButtonManagerChat.ringKitchen:
        return MyColor.teriary500;
      case TypeButtonManagerChat.report:
        return MyColor.primary500;
    }
  }

  Color get textColor {
    switch (this) {
      case TypeButtonManagerChat.interrupt:
        return Colors.white;
      case TypeButtonManagerChat.ringKitchen:
        return Colors.white;
      case TypeButtonManagerChat.report:
        return Colors.white;
    }
  }
}
