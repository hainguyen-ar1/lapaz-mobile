import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/strings/asset_path.dart';

///[:tablet, :admin, :talent, :kitchen]
enum TypeUserLogin {
  tablet("tablet"),
  admin("admin"),
  talent("talent"),
  kitchen("kitchen");

  final String text;
  const TypeUserLogin(this.text);
}

extension ValueOnTypeUserLogin on TypeUserLogin {
  Widget get avatarUserLogin {
    switch (this) {
      case TypeUserLogin.tablet:
        return SvgPicture.asset(AssetPath().avtUser);
      case TypeUserLogin.admin:
        return SvgPicture.asset(AssetPath().avtAdmin);
      case TypeUserLogin.talent:
        return Image.asset(AssetPath().avatarIdol);
      case TypeUserLogin.kitchen:
        return SvgPicture.asset(AssetPath().avtKitchen);
    }
  }
}
