import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

class ItemOrder extends StatelessWidget {
  const ItemOrder({super.key});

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
              color: Colors.blue,
            ),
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
                  'スパイシービーフマゼメン',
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
                        '200円',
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
                          SvgPicture.asset(AssetPath().icReduce),
                          const Spacer(),
                          const Text('2'),
                          const Spacer(),
                          SvgPicture.asset(AssetPath().icPlus),
                        ],
                      ),
                    ),
                    Container(
                      width: (MediaQuery.of(context).size.width / 3 - 129) / 3,
                      height: 24,
                      alignment: Alignment.centerRight,
                      child: Text(
                        '200円',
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
            // const Column(
            //   children: [
            //     Text("スパイシービーフマゼメン"),
            //     Row(
            //       children: [
            //         Text('200円'),
            //         Spacer(),
            //         Text('200円'),
            //         Spacer(),
            //         Text('200円'),
            //       ],
            //     )
            //   ],
            // )
          ],
        ),
      ),
    );
  }
}
