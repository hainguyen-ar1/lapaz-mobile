import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/order/widget/reception/item_order.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class DetailReception extends StatelessWidget {
  const DetailReception({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReceptionCubit, ReceptionState>(
      buildWhen: (previous, current) =>
          previous.changeItemOrderCart != current.changeItemOrderCart,
      builder: (context, state) {
        return Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height -
                  264 -
                  24, //24 safe area header
              child: Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 24, top: 24, right: 24),
                  child: ListView.builder(
                    itemCount: state.itemOrderCart.length,
                    itemBuilder: (context, index) {
                      return ItemOrder(
                        data: state.itemOrderCart[index],
                      );
                    },
                  ),
                ),
              ),
            ),
            BottomDetailReception(
              totalItemOrderCart: context.read<ReceptionCubit>().totalPrice,
            ),
          ],
        );
      },
    );
  }
}

class BottomDetailReception extends StatelessWidget {
  final int totalItemOrderCart;
  const BottomDetailReception({super.key, required this.totalItemOrderCart});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 132,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(4, -1), // Shadow position
          ),
        ],
      ),
      padding: const EdgeInsets.only(
        left: 24,
        top: 16,
        right: 24,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(StringContent.total.text),
              const Spacer(),
              Text(
                '$totalItemOrderCart ${StringContent.unitCurrency.text}',
                style: MyTextStyle.weight500With(size: 20, lineHeight: 24)
                    .copyWith(color: MyColor.neutral900),
              ),
            ],
          ),
          const SizedBox(
            height: 16,
          ),
          SimpleButton(
              type: TypeSimpButton.orange,
              onTap: () {
                context.read<ReceptionCubit>().createOrder(onRes: (sucess) {
                  sucess.when(
                    success: (success) {
                      context.showSnackBar(
                          content: sucess.response.message ?? '');
                    },
                    error: (error) {
                      context.showSnackBar(content: error.content ?? '');
                    },
                  );
                });
              },
              content: StringContent.confirm.text,
              enable: context.read<ReceptionCubit>().totalItemOrderCart > 0,
              textStyle: MyTextStyle.weight700With(size: 20, lineHeight: 24)
                  .copyWith(color: Colors.white),
              width: MediaQuery.of(context).size.width / 3 - 48,
              height: 52)
        ],
      ),
    );
  }
}
