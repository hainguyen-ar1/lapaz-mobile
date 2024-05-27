import 'package:flutter/material.dart';
import 'package:lapaz/const/style/color.asset.dart';

class MyTextStyle {
  static const TextStyle titleIconStyle = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      height: 1.5,
      textBaseline: TextBaseline.ideographic);

  static const TextStyle title1 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: MyColor.neutralPrimaryText,
    height: 20 / 14,
  );

  static const TextStyle title2 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: MyColor.neutralPrimaryText,
    height: 16 / 12,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w500,
    color: MyColor.neutralPrimaryText,
    height: 48 / 32,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: MyColor.neutralPrimaryText,
    height: 32 / 24,
  );

  static const TextStyle heading4 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: MyColor.neutralPrimaryText,
    height: 28 / 20,
  );

  static const TextStyle heading5 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: MyColor.neutralPrimaryText,
    height: 24 / 16,
  );

  static const TextStyle body1 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: MyColor.neutralPrimaryText,
    height: 20 / 14,
  );

  static const TextStyle body2 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: MyColor.neutralPrimaryText,
    height: 16 / 12,
  );

  static const TextStyle body3 = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: MyColor.neutralPrimaryText,
    height: 12 / 10,
  );

  static var caption = const TextStyle(
    fontSize: 8,
    fontWeight: FontWeight.w400,
    color: MyColor.neutralPrimaryText,
    height: 10 / 8,
  );
  static const TextStyle w6_2233 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 22,
    height: 33 / 22,
  );
  static const TextStyle w6_88114 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 88,
    height: 114 / 88,
  );

  static const TextStyle w6_1218 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 12,
    height: 18 / 12,
  );
  static const TextStyle w6_1824 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 18,
    height: 24 / 18,
  );

  static const TextStyle w6_1216 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 12,
    height: 16 / 12,
  );
  static const TextStyle w6_1620 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 16,
    height: 20 / 16,
  );
  static const TextStyle w6_1624 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 16,
    height: 24 / 16,
  );
  static const TextStyle w6_4060 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 40,
    height: 60 / 40,
  );

  static const TextStyle w6_1421 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 14,
    height: 21 / 14,
  );

  static const TextStyle w6_2030 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 20,
    height: 30 / 20,
  );
  static const TextStyle w6_2026 = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 20,
    height: 26 / 20,
  );

  static const TextStyle w4_1416 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 16 / 14,
  );
  static const TextStyle w4_1415 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 15 / 14,
  );
  static const TextStyle w5_1418 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 18 / 14,
  );

  static const TextStyle w4_1217 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 17 / 12,
  );

  static const TextStyle w4_5673 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 56,
    height: 73 / 56,
  );

  static const TextStyle w4_1624 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 24 / 16,
  );

  static const TextStyle interW4_1215 = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 15,
    height: 15 / 12,
  );

  static const TextStyle w4_1823 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 18,
    height: 23 / 18,
  );

  static const TextStyle w5_1421 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 21 / 14,
  );
  static const TextStyle w5_1218 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 12,
    height: 18 / 12,
  );
  static const TextStyle w5_2024 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 20,
    height: 20 / 24,
  );
  static TextStyle weight400With(
      {required double size, required double lineHeight}) {
    return TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: size,
      height: lineHeight / size,
    );
  }

  static TextStyle weight500With(
      {required double size, required double lineHeight}) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: size,
      height: lineHeight / size,
    );
  }

  static TextStyle weight700With(
      {required double size, required double lineHeight}) {
    return TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: size,
      height: lineHeight / size,
    );
  }

  static const TextStyle w3_1216 = TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 12,
    height: 16 / 12,
  );
  static const TextStyle w3_1421 = TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 14,
    height: 21 / 14,
  );

  static const TextStyle w3_1620 = TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 16,
    height: 20 / 16,
  );

  static var liveStreamTextButton = const TextStyle(
    fontSize: 6,
    fontWeight: FontWeight.w400,
    color: MyColor.neutralPrimaryText,
    height: 8 / 6,
  );

  static var styleTextBtnLogin = const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: MyColor.colorBtnLogin,
    height: 8 / 6,
  );
}

extension LinkTextStyle on TextStyle {
  TextStyle get link {
    return copyWith(
        color: Colors.transparent,
        decorationColor: MyColor.primayMain,
        shadows: [
          const Shadow(color: MyColor.primayMain, offset: Offset(0, -3))
        ],
        decoration: TextDecoration.underline,
        decorationThickness: 1);
  }
}
