import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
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
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                    left: 24.width, top: 24.height, right: 24.width),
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
      height: 132.height,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4.height,
            offset: const Offset(4, -1), // Shadow position
          ),
        ],
      ),
      padding: EdgeInsets.only(
        left: 24.width,
        top: 16.height,
        right: 24.width,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                StringContent.total.text,
                style: MyTextStyle.weight400With(
                    size: 14.height, lineHeight: 18.height),
              ),
              const Spacer(),
              Text(
                '$totalItemOrderCart ${StringContent.unitCurrency.text}',
                style: MyTextStyle.weight500With(
                        size: 20.height, lineHeight: 24.height)
                    .copyWith(color: MyColor.neutral900),
              ),
            ],
          ),
          SizedBox(
            height: 16.height,
          ),
          SimpleButton(
              type: TypeSimpButton.orange,
              onTap: () {
                context.showDialogAcceptOrNot(
                  title: StringContent.titleComfirmOrder.text,
                  content: StringContent.contentComfirmOrder.text,
                  buttonContent: StringContent.order.us,
                  buttonCancel: StringContent.cancel.us,
                  onClick: () async {
                    context.showLoadingDialog(callback: (dContext) {
                      context.read<ReceptionCubit>().createOrder(
                          onRes: (sucess) {
                        sucess.when(
                          success: (success) {
                            dContext.pop();
                            context.pop();
                            context.read<ReceptionCubit>().showHistory();
                          },
                          error: (error) {
                            dContext.pop();
                            context.showSnackBar(content: error.content ?? '');
                          },
                        );
                      });
                    });
                  },
                  onCancel: () {},
                );
              },
              content: StringContent.confirm.text,
              enable: context.read<ReceptionCubit>().totalItemOrderCart > 0,
              textStyle: MyTextStyle.weight700With(
                      size: 20.height, lineHeight: 24.height)
                  .copyWith(color: Colors.white),
              width: MediaQuery.of(context).size.width / 3 - 48.width,
              height: 52.height)
        ],
      ),
    );
  }
}
