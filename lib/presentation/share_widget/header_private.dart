import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class HeaderPrivate extends StatelessWidget {
  const HeaderPrivate({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      color: const Color(0xFF99540D),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 24, top: 6, bottom: 6),
            child: SvgPicture.asset(AssetPath().logo),
          ),
          const SizedBox(
            width: 16,
          ),
          SvgPicture.asset(AssetPath().lineMeo),
          const Spacer(),
          Text(
            StringContent.privateHeader.text,
            style: MyTextStyle.weight500With(size: 20, lineHeight: 24 / 20)
                .copyWith(color: Colors.white),
          ),
          const SizedBox(
            width: 24,
          )
        ],
      ),
    );
  }
}
