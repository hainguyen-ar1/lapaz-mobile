import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/button_navbar.type.dart';

class NavBarButton extends StatelessWidget {
  final TypeNavBar typeNavBar;
  final bool isSelected;
  final VoidCallback onTap;
  const NavBarButton(
      {super.key,
      required this.typeNavBar,
      required this.isSelected,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap.call(),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.width),
        height: 56.height,
        decoration: BoxDecoration(
          color:
              isSelected ? Colors.white.withOpacity(0.3) : Colors.transparent,
          borderRadius: BorderRadius.circular(16.height),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 32.height, width: 32.width,child: SvgPicture.asset(typeNavBar.iconPath)),
            SizedBox(
              width: 16.width,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  typeNavBar.textJP,
                  style: MyTextStyle.weight500With(
                          size: 18.height, lineHeight: 24.height)
                      .copyWith(color: Colors.white),
                ),
                Text(
                  typeNavBar.textENG,
                  style: MyTextStyle.weight500With(
                          size: 18.height, lineHeight: 24.height)
                      .copyWith(color: Colors.white),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
