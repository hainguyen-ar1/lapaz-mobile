import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/enum.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/data/model/order/category_lv3.res.dart';
import 'package:lapaz/presentation/order/reception_cubit/item_order_cart.model.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class ItemDishe extends StatelessWidget {
  final ItemCateLv3 dataItem;
  const ItemDishe({
    super.key,
    required this.dataItem,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 208.height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.height),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 2.height,
            offset: const Offset(0, 1), // Shadow position
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.height), // Bo góc trên bên trái
              topRight: Radius.circular(16.height), // Bo góc trên bên phải
            ), // Đặt bán kính bo góc
            child: Image.network(
              dataItem.imageUrl ?? "",
              height: 108.height,
              width: double.infinity,
              fit: BoxFit.fill,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  AssetPath().icNoImage,
                  fit: BoxFit.fill,
                  height: 108.height,
                  width: double.infinity,
                );
              },
            ),
          ),
          SizedBox(
            height: 16.height,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.height),
            child: SizedBox(
              height: 36.height,
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  dataItem.name ?? "",
                  style: MyTextStyle.weight500With(
                          size: 14.height, lineHeight: 18.height)
                      .copyWith(color: MyColor.neutral900),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
          // const Spacer(),
          Padding(
            padding: EdgeInsets.only(
                left: 8.width, right: 8.height, bottom: 8.width),
            child: Row(
              children: [
                SizedBox(
                  width: 100.width,
                  child: Text(
                    "${dataItem.price ?? "*"} ${StringContent.unitCurrency.text}",
                    style: MyTextStyle.weight400With(
                            size: 14.height, lineHeight: 18.height)
                        .copyWith(color: MyColor.neutral700),
                  ),
                ),
                const Spacer(),
                BlocBuilder<ReceptionCubit, ReceptionState>(
                  builder: (context, receptionState) {
                    return WrapDisableMultiClick(
                      onTap: () {
                        var count = 0;
                        for (var element in receptionState.itemOrderCart) {
                          if (element.item.id == dataItem.id) {
                            count = element.quantity;
                            break;
                          }
                        }
                        if (count >= (dataItem.quantity ?? 0)) {
                          showPaymentResultFailure(context: context, number: dataItem.quantity ?? 0);
                          return;
                        }
                        context.read<ReceptionCubit>().showReception();
                        context.read<ReceptionCubit>().addItemOrderCart(
                            newItem: ItemOrderCart(item: dataItem, quantity: 1));
                      },
                      child: SvgPicture.asset(
                        AssetPath().icPlus,
                      ),
                    );
                  },
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
  void showPaymentResultFailure(
      {required BuildContext context, required int number}) {
    showDialogVertical(
      context: context,
      title: StringContent.titleExceededQuantity.text,
      content: StringContent.contentExceededQuantity(number).text,
      // content: StringContent.paymentFailureDes.text,
      iconTop: Image.asset(
        AssetPath().icFailure,
        width: 80.width,
        height: 80.height,
      ),
      canClickOutside: true,
      button: SimpleButton(
          type: TypeSimpButton.orange,
          content: StringContent.navHome.text,
          width: 312.width,
          height: 52.height,
          onTap: () {
            context.pop();
          }),
    );
  }
  Future showDialogVertical({
    required BuildContext context,
    required String title,
    required String content,
    Widget? iconTop,
    Widget? button,
    VoidCallback? onTap,
    bool? canClickOutside,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: canClickOutside ?? false,
      builder: (context) {
        return PopScope(
          canPop: true,
          child: Center(
            child: Container(
              width: 360.width,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32.height)),
              padding: EdgeInsets.symmetric(
                  horizontal: 24.width, vertical: 32.height),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        bottom: (iconTop != null) ? 32.height : 0),
                    child: iconTop ?? const SizedBox(),
                  ),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: MyTextStyle.weight500With(
                            size: 20.height, lineHeight: 24.height)
                        .copyWith(color: MyColor.neutral900),
                  ),
                  SizedBox(
                    height: 16.height,
                  ),
                  Text(content,
                      textAlign: TextAlign.center,
                      style: MyTextStyle.weight400With(
                              size: 14.height, lineHeight: 18.height)
                          .copyWith(color: MyColor.neutral500)),
                  SizedBox(
                    height: 32.height,
                  ),
                  GestureDetector(
                    onTap: () {
                      onTap?.call();
                    },
                    child: button ?? const SizedBox(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }