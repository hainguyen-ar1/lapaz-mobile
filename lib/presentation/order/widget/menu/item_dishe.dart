import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class ItemDishe extends StatelessWidget {
  final String imageUrl;
  final String name;
  final double price;
  const ItemDishe(
      {super.key,
      required this.imageUrl,
      required this.name,
      required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 208,
      width: ((MediaQuery.of(context).size.width * 17 / 30) - 72) / 4,
      decoration: BoxDecoration(
        color: MyColor.neutral100,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 2,
            offset: Offset(0, 1), // Shadow position
          ),
        ],
      ),
      child: Column(
        children: [
          Image.network(
            imageUrl,
            height: 108,
            fit: BoxFit.contain,
          ),
          SizedBox(
            height: 16,
          ),
          SizedBox(
            height: 36,
            child: Text(
              name,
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
                  "$price円",
                  style:
                      MyTextStyle.weight400With(size: 14, lineHeight: 18 / 14)
                          .copyWith(color: MyColor.neutral700),
                ),
                const Spacer(),
                SvgPicture.asset(AssetPath().icPlus)
              ],
            ),
          )
        ],
      ),
    );
  }
}
