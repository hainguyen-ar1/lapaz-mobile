import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';

import 'item_leftbar_cubit/item.leftbar.cubit.dart';
import 'item_leftbar_cubit/item.leftbar.cubit.state.dart';

class ItemChatKitchen extends StatelessWidget {
  const ItemChatKitchen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ItemLeftBarCubit, ItemLeftBarCubitState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(top: 16.height),
          child: Container(
            width: 352.width,
            height: 48.height,
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.name,
                        style: MyTextStyle.weight500With(
                                size: 18.height, lineHeight: 20.height)
                            .copyWith(color: Colors.black),
                      ),
                      Text(
                        StringContent.contentMessageOperation(state.lastMessage).text,
                        overflow: TextOverflow.ellipsis,
                        style: MyTextStyle.weight400With(
                                size: 14.height, lineHeight: 20.height)
                            .copyWith(color: MyColor.neutral500),
                      ),
                    ],
                  ),
                ),
                state.countUnread!=0?
                SizedBox(
                  height: 48.height,
                  width: 40.width,
                  child: Stack(children: [
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        height: 24.height,
                        width: 24.height,
                        decoration: const BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.all(Radius.circular(30))
                            // shape: BoxShape.circle,
                            ),
                        child: Center(
                          child: FittedBox(
                            child: Text(
                              state.countUnread.toString(),
                              style: MyTextStyle.weight700With(
                                      size: 14, lineHeight: 14)
                                  .copyWith(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ]),
                ):const SizedBox.shrink()
              ],
            ),
          ),
        );
      },
    );
  }
}
