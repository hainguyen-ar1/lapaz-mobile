import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';

enum TypeSimpButton { orange, orange2, red, grey }

extension ValueOfEnumTypeSimpButton on TypeSimpButton {
  Color get borderColor {
    switch (this) {
      case TypeSimpButton.orange:
        return MyColor.primary300;
      case TypeSimpButton.red:
        return MyColor.error300;
      case TypeSimpButton.grey:
        return MyColor.neutral100;
      case TypeSimpButton.orange2:
        return MyColor.teriary300;
    }
  }

  Color get color {
    switch (this) {
      case TypeSimpButton.orange:
        return MyColor.primary500;
      case TypeSimpButton.red:
        return MyColor.error500;
      case TypeSimpButton.grey:
        return MyColor.neutral50;
      case TypeSimpButton.orange2:
        return MyColor.teriary500;
    }
  }

  Color get textColor {
    switch (this) {
      case TypeSimpButton.orange:
        return Colors.white;
      case TypeSimpButton.red:
        return Colors.white;
      case TypeSimpButton.grey:
        return Colors.black;
      case TypeSimpButton.orange2:
        return Colors.white;
    }
  }
}
