import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/presentation/order/reception_cubit/item_order_cart.model.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';

class ItemOrder extends StatelessWidget {
  final ItemOrderCart data;
  const ItemOrder({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: SizedBox(
        height: 64,
        width: MediaQuery.of(context).size.width / 3 - 48,
        child: Row(
          children: [
            Container(
                height: 64,
                width: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: const DecorationImage(
                    image: NetworkImage(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxRmYX4OqLGoOrbQXe2XFcDAbNphmu7dgkdQ&s"),
                    fit: BoxFit.cover,
                  ),
                )),
            const SizedBox(
              width: 16,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 3,
                ),
                Text(
                  data.item.name ?? "",
                  style:
                      MyTextStyle.w5_1418.copyWith(color: MyColor.neutral900),
                ),
                const Spacer(),
                Row(
                  children: [
                    Container(
                      width: (MediaQuery.of(context).size.width / 3 - 129) / 3,
                      height: 24,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '${data.item.price ?? 0}${StringContent.unitCurrency.text}',
                        style: MyTextStyle.weight400With(
                                size: 14, lineHeight: 18 / 14)
                            .copyWith(color: MyColor.neutral700),
                      ),
                    ),
                    Container(
                      width: (MediaQuery.of(context).size.width / 3 - 129) / 3,
                      height: 24,
                      color: Colors.white,
                      child: Row(
                        children: [
                          GestureDetector(
                              onTap: () {
                                context.read<ReceptionCubit>().addItemOrderCart(
                                    newItem: ItemOrderCart(
                                        item: data.item, quantity: -1));
                              },
                              child: SvgPicture.asset(AssetPath().icReduce)),
                          const Spacer(),
                          Text(data.quantity.toString()),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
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
                      width: (MediaQuery.of(context).size.width / 3 - 129) / 3,
                      height: 24,
                      alignment: Alignment.centerRight,
                      child: Text(
                        '${(data.item.price ?? 1) * data.quantity}${StringContent.unitCurrency.text}',
                        style: MyTextStyle.weight400With(
                                size: 14, lineHeight: 18 / 14)
                            .copyWith(color: MyColor.neutral700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 3,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
