import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/order/category_lv3.res.dart';
import 'package:lapaz/data/model/order/search_product.res.dart';
import 'package:lapaz/presentation/order/reception_cubit/item_order_cart.model.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';

class BoxSearch extends StatelessWidget {
  const BoxSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 104.width, top: 64.height),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: 320.width,
            height: 360.height,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 7,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: BlocBuilder<ReceptionCubit, ReceptionState>(
              buildWhen: (previous, current) =>
                  previous.listSearchChange != current.listSearchChange ||
                  previous.itemOrderCart != current.itemOrderCart ||
                  previous.changeItemOrderCart != current.changeItemOrderCart,
              builder: (context, state) {
                return ListView.builder(
                  itemCount: state.listSearch.length,
                  itemBuilder: (context, index) {
                    var itemSelected = state.itemOrderCart.firstWhere((element) =>
                        element.item.id ==
                        state.listSearch[index].toItemCateLv3.id, orElse: () => ItemOrderCart(item: ItemCateLv3(), quantity: 0));
                    return WrapDisableMultiClick(
                        onTap: () {
                          context.read<ReceptionCubit>().addItemOrderCart(
                              newItem: ItemOrderCart(
                                  item: state.listSearch[index].toItemCateLv3,
                                  quantity: 1));
                        },
                        child: ItemInBoxSearch(
                            data: state.listSearch[index],
                            isSelected:
                                itemSelected.item.id == null ? false : true));
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ItemInBoxSearch extends StatelessWidget {
  final DataSearchPrduct data;
  final bool isSelected;
  const ItemInBoxSearch(
      {super.key, required this.data, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
              color: isSelected ? MyColor.neutral100 : MyColor.neutralBackground),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.width),
        child: SizedBox( 
          height: 96.height,
          child: Column(
            children: [
              SizedBox(
                height: 16.height,
              ),
              SizedBox(
                height: 64.height,
                child: Row(
                  children: [
                    SizedBox(
                      width: 64.width,
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(
                          Radius.circular(16.height), // Bo góc trên bên trái
                        ), // Đặt bán kính bo góc
                        child: Image.network(
                          data.image ?? '',
                          height: 64.height,
                          width: 64.height,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              AssetPath().icNoImage,
                              fit: BoxFit.fill,
                              width: double.infinity,
                            );
                          },
                        ),
                      ),
                    ),
                    Container(
                      width: 8.width,
                    ),
                    SizedBox(
                      width: (320 - 16 * 2 - 64 - 8).width,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 7.height,
                          ),
                          Text(
                            data.name ?? "",
                            style: MyTextStyle.weight500With(
                                    size: 14.height, lineHeight: 18.height)
                                .copyWith(color: MyColor.neutral900),
                          ),
                          SizedBox(
                            height: 8.height,
                          ),
                          SizedBox(
                            width: (320 - 16 * 2 - 64 - 8).width,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                    '${data.price ?? '*'}${StringContent.unitCurrency.text}',
                                    style: MyTextStyle.weight400With(
                                            size: 14.height,
                                            lineHeight: 18.height)
                                        .copyWith(color: MyColor.neutral700)),
                                const Spacer(),
                                WrapDisableMultiClick(
                                    onTap: () {
                                      context
                                          .read<ReceptionCubit>()
                                          .addItemOrderCart(
                                              newItem: ItemOrderCart(
                                                  item: data.toItemCateLv3,
                                                  quantity: 1));
                                    },
                                    child: SvgPicture.asset(AssetPath().icPlus))
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 15.height,
              ),
              Container(
                height: 1.height,
                color: MyColor.neutral100,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
