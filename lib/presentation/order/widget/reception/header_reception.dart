import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/order/widget/reception/button_reception.dart';

class HeaderReception extends StatelessWidget {
  final bool showHistory;
  const HeaderReception({super.key, required this.showHistory});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 132,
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
              height: 60,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(color: MyColor.neutral100),
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(
                    width: 24,
                  ),
                  SvgPicture.asset(
                    AssetPath().icBell,
                    color: Colors.black,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Text(
                    '端末1-A',
                    style:
                        MyTextStyle.weight500With(size: 20, lineHeight: 24 / 20)
                            .copyWith(color: MyColor.neutral900),
                  ),
                  const Spacer(),
                  ButtonReception(
                      onPressed: () {
                        context.read<ReceptionCubit>().showReception();
                      },
                      typeButtonReception: TypeButtonReception.cart,
                      isSelected: !showHistory),
                  const SizedBox(
                    width: 8,
                  ),
                  ButtonReception(
                      onPressed: () =>
                          context.read<ReceptionCubit>().showHistory(),
                      typeButtonReception: TypeButtonReception.history,
                      isSelected: showHistory),
                  const SizedBox(
                    width: 24,
                  )
                ],
              ),
            ),
            Container(
              height: 72,
              width: double.infinity,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 24),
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
                style: MyTextStyle.weight500With(size: 18, lineHeight: 24 / 18)
                    .copyWith(color: MyColor.neutral900),
              ),
            )
          ],
        ));
  }
}
