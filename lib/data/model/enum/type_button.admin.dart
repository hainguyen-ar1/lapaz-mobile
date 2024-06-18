import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';

enum TypeButtonAdmin { interrupt, ringKitchen }

extension ValueOfTypeButtonAdmin on TypeButtonAdmin {
  Color get borderColor {
    switch (this) {
      case TypeButtonAdmin.interrupt:
        return MyColor.error300;
      case TypeButtonAdmin.ringKitchen:
        return MyColor.teriary300;
    }
  }

  Color get color {
    switch (this) {
      case TypeButtonAdmin.interrupt:
        return MyColor.error500;
      case TypeButtonAdmin.ringKitchen:
        return MyColor.teriary500;
    }
  }

  Color get textColor {
    switch (this) {
      case TypeButtonAdmin.interrupt:
        return Colors.white;
      case TypeButtonAdmin.ringKitchen:
        return Colors.white;
    }
  }
}
