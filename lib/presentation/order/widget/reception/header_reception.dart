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
                    '${(context.read<UserRepository>().getUser()?.seat?.name ?? '').toString()}-${(context.read<UserRepository>().getUser()?.zone?.name ?? '').toString()}',
                    style: MyTextStyle.weight500With(
                            size: 20.height, lineHeight: 24.height)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 50.height,
                    width: 50.width,
                    child: Stack(children: [
                      Center(
                        child: ButtonReception(
                            onPressed: () {
                              context.read<ReceptionCubit>().showReception();
                            },
                            typeButtonReception: TypeButtonReception.cart,
                            isSelected: !showHistory),
                      ),
                      BlocBuilder<ReceptionCubit, ReceptionState>(
                        builder: (context, state) {
                          var itemOrderCart = context
                              .read<ReceptionCubit>()
                              .state
                              .itemOrderCart;
                          int totalQuantity = itemOrderCart.fold(
                              0, (sum, item) => sum + item.quantity);
                          return totalQuantity > 0
                              ? SizedBox(
                                  width: 50.width,
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 30.width,
                                      ),
                                      Container(
                                        height: 20.height,
                                        width: 20.width,
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: MyColor.neutral100,
                                          ),
                                        ),
                                        child: Text(
                                          '$totalQuantity',
                                          style: MyTextStyle.weight500With(
                                                  size: 12.height,
                                                  lineHeight: 16.height)
                                              .copyWith(color: Colors.white),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox.shrink();
                        },
                      )
                    ]),
                  ),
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
