import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/order/category_lv3.res.dart';
import 'package:lapaz/presentation/order/reception_cubit/item_order_cart.model.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';

class ItemDishe extends StatelessWidget {
  final ItemCateLv3 dataItem;
  const ItemDishe({
    super.key,
    required this.dataItem,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 2,
            offset: const Offset(0, 1), // Shadow position
          ),
        ],
      ),
      child: Column(
        children: [
          Image.network(
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxRmYX4OqLGoOrbQXe2XFcDAbNphmu7dgkdQ&s",
            height: 108,
            fit: BoxFit.contain,
          ),
          const SizedBox(
            height: 16,
          ),
          SizedBox(
            height: 36,
            child: Text(
              dataItem.name ?? "",
              style: MyTextStyle.weight500With(size: 14, lineHeight: 18 / 14)
                  .copyWith(color: MyColor.neutral900),
              // maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, bottom: 16),
            child: Row(
              children: [
                Text(
                  "${dataItem.price ?? "*"} ${StringContent.unitCurrency.text}",
                  style:
                      MyTextStyle.weight400With(size: 14, lineHeight: 18 / 14)
                          .copyWith(color: MyColor.neutral700),
                ),
                const Spacer(),
                WrapDisableMultiClick(
                  onTap: () {
                    context.read<ReceptionCubit>().addItemOrderCart(
                        newItem: ItemOrderCart(item: dataItem, quantity: 1));
                  },
                  child: SvgPicture.asset(
                    AssetPath().icPlus,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
