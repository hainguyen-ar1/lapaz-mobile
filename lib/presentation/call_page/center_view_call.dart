import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class CenterViewCall extends StatelessWidget {
  const CenterViewCall({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 192,
          width: 192,
          child: Image.asset(AssetPath().avatarCall),
        ),
        const SizedBox(
          height: 16,
        ),
        Text(
          StringContent.calling.text,
          style: MyTextStyle.weight500With(size: 18, lineHeight: 24 / 18)
              .copyWith(color: Colors.white),
        ),
        const SizedBox(
          height: 24,
        ),
        Text(
          StringContent.happyWaiting.text,
          style: MyTextStyle.weight400With(size: 16, lineHeight: 20 / 16)
              .copyWith(color: MyColor.neutral300),
        ),
        const SizedBox(
          height: 32,
        ),
        SimpleButton(
          // onTap: ,
          onTap: () {
            context.read<NavbarCubit>().changePageView(index: 0);
          },
          type: TypeSimpButton.orange,
          content: StringContent.endCall.text,
          width: 148,
          height: 52,
        )
      ],
    );
  }
}
