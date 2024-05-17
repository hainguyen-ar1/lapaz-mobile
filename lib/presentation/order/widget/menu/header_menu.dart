import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/router/router.main.dart';
import 'package:lapaz/router/router.path.dart';

class HeaderMenu extends StatelessWidget {
  const HeaderMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: MyColor.neutral200),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              context.popUntilPath(MainRouterPath.routerHomePage);
            },
            child: Container(
              color: Colors.transparent,
              height: 60,
              child: Row(
                children: [
                  const SizedBox(
                    width: 24,
                  ),
                  SvgPicture.asset(
                    AssetPath().icHome,
                    color: Colors.black,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Text(
                    StringContent.home.text,
                    style:
                        MyTextStyle.weight500With(size: 16, lineHeight: 20 / 16)
                            .copyWith(color: Colors.black),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          SizedBox(
            height: 40,
            width: 280,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                alignLabelWithHint: true,
                hintStyle:
                    MyTextStyle.weight400With(size: 14, lineHeight: 18 / 14)
                        .copyWith(color: MyColor.neutral400),
                prefixIcon: const Icon(
                  Icons.search,
                  color: MyColor.neutral500,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(
                    width: 1,
                    color: MyColor.neutral200,
                  ),
                ),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 10), // Add this line
              ),
            ),
          ),
          const SizedBox(
            width: 24,
          )
        ],
      ),
    );
  }
}
