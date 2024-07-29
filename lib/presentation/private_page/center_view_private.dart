import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class CenterViewPrivate extends StatelessWidget {
  const CenterViewPrivate({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            StringContent.onPrivacyMode.text,
            style: MyTextStyle.title1.copyWith(
                fontSize: 42.0.height,
                fontWeight: FontWeight.w700,
                color: Colors.white),
          ),
          Text(
            StringContent.onPrivacyMode.us ?? "",
            style: MyTextStyle.title1.copyWith(
                fontSize: 24.0.height,
                fontWeight: FontWeight.w500,
                color: Colors.white),
          ),
          Padding(
            padding: EdgeInsets.only(top: 32.0.height, bottom: 32.0.height),
            child: Image.asset(
              AssetPath().imageDonotDisturb,
              width: 206.0.width,
            ),
          ),
          SimpleButton(
              onTap: () {
                context
                    .read<NavbarCubit>()
                    .changePageView(type: PageViewType.home);
              },
              type: TypeSimpButton.orange,
              content: StringContent.openLock.text,
              width: 128.0.width,
              height: 72.0.height),
        ],
      ),
    );
  }
}
