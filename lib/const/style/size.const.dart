import 'package:flutter/material.dart';

class SizeConst {
  static BorderRadiusGeometry borderRarius40 =
      const BorderRadius.all(Radius.circular(40));
  static BorderRadiusGeometry borderRarius48 =
      const BorderRadius.all(Radius.circular(48));
  static BorderRadiusGeometry borderRarius16 =
      const BorderRadius.all(Radius.circular(16));
  static BorderRadiusGeometry borderRarius8 =
      const BorderRadius.all(Radius.circular(8));
  static BorderRadiusGeometry borderRariusWith({required double radius}) =>
      BorderRadius.all(Radius.circular(radius));

  static double sizeWidth({required BuildContext context}) =>
      MediaQuery.of(context).size.width;
  static double widthPadding32({required BuildContext context}) =>
      MediaQuery.of(context).size.width - 32;
  static double widthPaddingWith(
          {required BuildContext context, required double withs}) =>
      MediaQuery.of(context).size.width - withs;

  static double sizeHeight({required BuildContext context}) =>
      MediaQuery.of(context).size.height;
}

class ResUri {
  static String noImage =
      'https://st4.depositphotos.com/14953852/24787/v/450/depositphotos_247872612-stock-illustration-no-image-available-icon-vector.jpg';
}
