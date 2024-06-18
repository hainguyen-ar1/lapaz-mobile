import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/share_widget/simp_button_icon.dart';

class BottomActionCallAdmin extends StatelessWidget {
  const BottomActionCallAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Row(
        children: [
          SvgPicture.asset(AssetPath().icMic
              //  AssetPath().icMicDisable,
              ),
          const SizedBox(
            width: 16,
          ),
          SvgPicture.asset(
            AssetPath().icEmotion,
          ),
          const SizedBox(
            width: 16,
          ),
          WrapDisableMultiClick(
            onTap: () {},
            child: SvgPicture.asset(
              AssetPath().icEndCall,
            ),
          ),
          const SizedBox(
            width: 16,
          ),
          const Spacer(),
          SimpleButtonIcon(
            type: TypeSimpButton.orange,
            content: StringContent.order.text,
            width: 120.width,
            icon: SvgPicture.asset(
              AssetPath().icOrder,
            ),
            paddingIconText: 8.width,
            paddingHorizontal: 24.width,
            height: 52.width,
            onTap: () {
              print('---to order');
            },
          ),
        ],
      ),
    );
  }
}
