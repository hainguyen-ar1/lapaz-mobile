import 'package:flutter/material.dart';

enum ColorMotion {
  motion1,
  motion2,
  motion3,
  motion4,
  motion5,
  motion6,
  motion7,
  motion8
}

extension ColorMotionExtension on ColorMotion {
  Color get color {
    switch (this) {
      case ColorMotion.motion1:
        return const Color(0xffF2C254);
      case ColorMotion.motion2:
        return const Color(0xff6890DF);
      case ColorMotion.motion3:
        return const Color(0xffECB8B7);
      case ColorMotion.motion4:
        return const Color(0xffFFFFFF);
      case ColorMotion.motion5:
        return const Color(0xff56C37C);
      case ColorMotion.motion6:
        return const Color(0xffEE9555);
      case ColorMotion.motion7:
        return const Color(0xffA6A6B0);
      case ColorMotion.motion8:
        return const Color(0xffF28DA8);
      default:
        return const Color(0xffFFD700);
    }
  }
}
