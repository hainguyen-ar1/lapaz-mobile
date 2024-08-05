import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import '../../all_cubit_chat/conversation_kitchen_cubit/conversation_kitchen_cubit.dart';
import 'manager.kitchen.cubit.dart';
import 'manager.kitchen.cubit.state.dart';

class ManagerKitchenPage extends StatelessWidget {
  const ManagerKitchenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConversationKitchenCubit, ConversationKitchenState>(
      builder: (context, state) {
        return state.conversations.isNotEmpty
            ? BlocBuilder<ManagerKitchenCubit, ManagerKitchenCubitState>(
                builder: (context, managerKitchenCubitState) {
                  return Container(
                    margin: EdgeInsets.only(top: 24.height),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          managerKitchenCubitState.nameUser,
                          style: MyTextStyle.heading5
                              .copyWith(fontSize: 16.height),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        SizedBox(
                          height: 8.height,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Text(
                                StringContent.contentMessageOperation(state.conversations.last.userName??"").text,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: MyTextStyle.heading5.copyWith(
                                    color: MyColor.colorTextTitleTable,
                                    fontSize: 16.height,
                                    height: 1,
                                    fontWeight: FontWeight.w400),
                              ),
                            ),
                            managerKitchenCubitState.countUnread > 0
                                ? Container(
                                    width: 24.height,
                                    height: 24.height,
                                    decoration: BoxDecoration(
                                        color: MyColor.error500,
                                        borderRadius:
                                            BorderRadius.circular(12.height)),
                                    padding: const EdgeInsets.all(5),
                                    child: Center(
                                      child: FittedBox(
                                        child: Text(
                                          "${managerKitchenCubitState.countUnread}",
                                          style: MyTextStyle.body1
                                              .copyWith(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink()
                          ],
                        )
                      ],
                    ),
                  );
                },
              )
            : const SizedBox.shrink();
      },
    );
  }
}
