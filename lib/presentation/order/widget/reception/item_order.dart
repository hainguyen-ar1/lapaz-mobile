import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/order/reception_cubit/item_order_cart.model.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/order/widget/menu/item_dishe.dart';

class ItemOrder extends StatelessWidget {
  final ItemOrderCart data;
  const ItemOrder({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.height),
      child: SizedBox(
        height: 64.height,
        width: MediaQuery.of(context).size.width / 3 - 48.width,
        child: Row(
          children: [
            Container(
              height: 64.height,
              width: 64.width,
              // decoration: BoxDecoration(
              //   borderRadius: BorderRadius.circular(16.height),
              //   image: DecorationImage(
              //     image: NetworkImage(data.item.imageUrl ?? ''),
              //     fit: BoxFit.cover,
              //   ),
              // ),
              child: Image.network(
                data.item.imageUrl ?? '',
                fit: BoxFit.fill,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    AssetPath().icNoImage,
                    fit: BoxFit.fill,
                  );
                },
              ),
            ),
            SizedBox(
              width: 16.width,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 3.height,
                ),
                Text(
                  data.item.name ?? "",
                  style: MyTextStyle.weight500With(
                          size: 14.height, lineHeight: 18.height)
                      .copyWith(color: MyColor.neutral900),
                ),
                const Spacer(),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 3 - 130.width,
                  child: Row(
                    children: [
                      Container(
                        width: (MediaQuery.of(context).size.width / 3 -
                                130.width) /
                            3 -5,
                        height: 24.height,
                        alignment: Alignment.centerLeft,
                        margin: const EdgeInsets.only(right: 5),
                        child: FittedBox(
                          child: Text(
                            '${data.item.price ?? 0}${StringContent.unitCurrency.text}',
                            style: MyTextStyle.weight400With(
                                    size: 14.height, lineHeight: 18.height)
                                .copyWith(color: MyColor.neutral700),
                          ),
                        ),
                      ),
                      Container(
                        width: (MediaQuery.of(context).size.width / 3 -
                                130.width) /
                            3,
                        height: 24.height,
                        color: Colors.white,
                        child: Row(
                          children: [
                            GestureDetector(
                                onTap: () {
                                  context
                                      .read<ReceptionCubit>()
                                      .addItemOrderCart(
                                          newItem: ItemOrderCart(
                                              item: data.item, quantity: -1));
                                },
                                child: SvgPicture.asset(AssetPath().icReduce)),
                            const Spacer(),
                            Text(
                              data.quantity.toString(),
                              style: MyTextStyle.weight500With(
                                      size: 16.height, lineHeight: 20.height)
                                  .copyWith(color: MyColor.neutral900),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () {
                                if(data.quantity >= (data.item.quantity??0)){
                                  showPaymentResultFailure(context: context, number: data.item.quantity ?? 0);
                                  return;
                                }
                                context.read<ReceptionCubit>().addItemOrderCart(
                                    newItem: ItemOrderCart(
                                        item: data.item, quantity: 1));
                              },
                              child: SvgPicture.asset(AssetPath().icPlus),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: (MediaQuery.of(context).size.width / 3 -
                                130.width) /
                            3 - 5,
                        height: 24.height,
                        alignment: Alignment.centerRight,
                        margin: const EdgeInsets.only(left: 5),
                        child: FittedBox(
                          child: Text(
                            '${(data.item.price ?? 1) * data.quantity}${StringContent.unitCurrency.text}',
                            style: MyTextStyle.weight400With(
                                    size: 14.height, lineHeight: 18.height)
                                .copyWith(color: MyColor.neutral700),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 3.height,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
