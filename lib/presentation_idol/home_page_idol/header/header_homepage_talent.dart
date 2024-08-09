import 'package:flutter/material.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/presentation_admin/home_page_admin/header/header_homepage_admin.dart';

class HeaderHomePageTalent extends StatelessWidget {
  const HeaderHomePageTalent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      width: double.infinity,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: MyColor.neutral100))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 72,
            width: 72,
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: MyColor.neutral100,
                ),
              ),
            ),
            child: Image.asset(
              AssetPath().logoLapaz,
              // height: 24.height,
              // width: 39.width,
            ),
          ),
          const Spacer(),
          const AvatarHeader(),
        ],
      ),
    );
  }
}
