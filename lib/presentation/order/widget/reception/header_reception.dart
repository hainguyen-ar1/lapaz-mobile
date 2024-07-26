import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/order/widget/reception/button_reception.dart';

class HeaderReception extends StatelessWidget {
  final bool showHistory;
  const HeaderReception({super.key, required this.showHistory});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 132.height,
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
              // bottom: BorderSide(color: MyColor.neutral200),
              left: BorderSide(color: MyColor.neutral100)),
        ),
        child: Column(
          children: [
            Container(
              height: 60.height,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(color: MyColor.neutral100),
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 24.width,
                  ),
                  SvgPicture.asset(
                    AssetPath().icBell,
                    color: Colors.black,
                  ),
                  SizedBox(
                    width: 8.width,
                  ),
                  Text(
                    '端末${(context.read<UserRepository>().getUser()?.id ?? '').toString()}-${(context.read<UserRepository>().getUser()?.id ?? '').toString()}',
                    style: MyTextStyle.weight500With(
                            size: 20.height, lineHeight: 24.height)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  const Spacer(),
                  ButtonReception(
                      onPressed: () {
                        context.read<ReceptionCubit>().showReception();
                      },
                      typeButtonReception: TypeButtonReception.cart,
                      isSelected: !showHistory),
                  SizedBox(
                    width: 8.width,
                  ),
                  ButtonReception(
                      onPressed: () =>
                          context.read<ReceptionCubit>().showHistory(),
                      typeButtonReception: TypeButtonReception.history,
                      isSelected: showHistory),
                  SizedBox(
                    width: 24.width,
                  )
                ],
              ),
            ),
            Container(
              height: 72.height,
              width: double.infinity,
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.only(left: 24.width),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(color: MyColor.neutral200),
                ),
              ),
              child: Text(
                showHistory
                    ? StringContent.historyRecept.text
                    : StringContent.detailRecept.text,
                style: MyTextStyle.weight500With(
                        size: 18.height, lineHeight: 24.height)
                    .copyWith(color: MyColor.neutral900),
              ),
            )
          ],
        ));
  }
}
