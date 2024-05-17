import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';

class ButtonReception extends StatelessWidget {
  final TypeButtonReception typeButtonReception;
  final bool isSelected;
  final Function()? onPressed;
  const ButtonReception(
      {super.key,
      required this.typeButtonReception,
      required this.isSelected,
      this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onPressed?.call(),
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? MyColor.primary500 : MyColor.neutral50,
        ),
        child: Center(
          child: SvgPicture.asset(
            typeButtonReception == TypeButtonReception.cart
                ? AssetPath().icCart
                : AssetPath().icClock,
            width: 24,
            height: 24,
            color: isSelected ? Colors.white : MyColor.neutral400,
          ),
        ),
      ),
    );
  }
}

enum TypeButtonReception { cart, history }
