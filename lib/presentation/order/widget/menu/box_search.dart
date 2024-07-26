import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/order/search_product.res.dart';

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
            child: ItemInBoxSearch(
              data: DataSearchPrduct(),
            ),
          ),
        ],
      ),
    );
  }
}

class ItemInBoxSearch extends StatelessWidget {
  final DataSearchPrduct data;
  const ItemInBoxSearch({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.width),
      child: SizedBox(
        height: 96.height,
        child: Column(
          children: [
            SizedBox(
              height: 16.height,
            ),
            Row(
              children: [
                SizedBox(
                  width: 64.width,
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(
                      Radius.circular(16.height), // Bo góc trên bên trái
                    ), // Đặt bán kính bo góc
                    child: Image.network(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxRmYX4OqLGoOrbQXe2XFcDAbNphmu7dgkdQ&s",
                      height: 64.height,
                      width: 64.height,
                      fit: BoxFit.cover,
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
                        data.name ?? "牛肉まぜ麺",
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
                                        size: 14.height, lineHeight: 18.height)
                                    .copyWith(color: MyColor.neutral700)),
                            Spacer(),
                            SvgPicture.asset(AssetPath().icPlus)
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
            SizedBox(
              height: 15.height,
            ),
            Divider(
              color: MyColor.neutral100,
              thickness: 1.height,
            ),
          ],
        ),
      ),
    );
  }
}
