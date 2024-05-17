import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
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
        padding: const EdgeInsets.symmetric(horizontal: 24),
        height: 64,
        decoration: BoxDecoration(
          color:
              isSelected ? Colors.white.withOpacity(0.3) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(typeNavBar.iconPath),
            const SizedBox(
              width: 16,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  typeNavBar.textJP,
                  style:
                      MyTextStyle.weight500With(size: 18, lineHeight: 24 / 18)
                          .copyWith(color: Colors.white),
                ),
                const SizedBox(
                  height: 24,
                ),
                Text(
                  typeNavBar.textENG,
                  style:
                      MyTextStyle.weight500With(size: 18, lineHeight: 24 / 18)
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
