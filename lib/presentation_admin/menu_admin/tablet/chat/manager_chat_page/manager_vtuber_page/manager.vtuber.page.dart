// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import '../../all_cubit_chat/conversation_vtuber_cubit/conversation_vtuber_cubit.dart';
import '../component/input.template.message.dart';
import '../component/item.template.message.dart';
import 'manager.vtuber.cubit.dart';
import 'manager.vtuber.cubit.state.dart';

class ManagerVtuberPage extends StatelessWidget {
  const ManagerVtuberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ManagerVtuberCubit, ManagerVtuberCubitState>(
      builder: (context, state) {
        return Stack(
          children: [
            Positioned.fill(
              child: Container(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Expanded(
                        child: SingleChildScrollView(
                      child: Column(
                        children: [
                          for (var i = 0; i < state.listTemplate.length; i++)
                            ItemTemplateMessage(
                              item: state.listTemplate[i],
                              onSend: () {
                                context
                                    .read<ConversationVtuberCubit>()
                                    .sendMessageTemplate(
                                        state.listTemplate[i].content ?? "");
                              },
                              onEdit: () {
                                context
                                    .read<ManagerVtuberCubit>()
                                    .onPopupAddMessage(
                                        index: state.listTemplate[i].id,
                                        isUpdateAction: true,
                                        name: state.listTemplate[i].name,
                                        content: state.listTemplate[i].content);
                              },
                              onDelete: () {
                                context
                                    .read<ManagerVtuberCubit>()
                                    .deleteTempalate(i);
                              },
                              openMenu: state.listHandle[i],
                              handleOpenMenu: (p0) {
                                print("object:");
                                context
                                    .read<ManagerVtuberCubit>()
                                    .onChangeEdit(i, p0);
                              },
                            ),
                          SizedBox(
                            height: 60.height,
                          )
                        ],
                      ),
                    )),
                    state.openPopupAddNew
                        ? Container(
                            padding: const EdgeInsets.only(top: 20, bottom: 20),
                            child: Column(
                              children: [
                                InputTeamplateMessage(
                                  controller: context
                                      .read<ManagerVtuberCubit>()
                                      .controllerNameTemplate,
                                  maxLines: 1,
                                  title: StringContent.titleTemplate.text,
                                ),
                                const SizedBox(height: 20),
                                InputTeamplateMessage(
                                  controller: context
                                      .read<ManagerVtuberCubit>()
                                      .controllerContentTemplate,
                                  maxLines: 3,
                                  title: StringContent.contentTemplate.text,
                                ),
                                const SizedBox(height: 20),
                                Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        context
                                            .read<ManagerVtuberCubit>()
                                            .offPopupAddMessage();
                                      },
                                      child: Container(
                                        height: 40.height,
                                        width: 141.width,
                                        decoration: BoxDecoration(
                                          color: MyColor.neutral300,
                                          border: Border.all(
                                              color: MyColor.neutral100,
                                              width: 3.width),
                                          borderRadius:
                                              BorderRadius.circular(16.height),
                                        ),
                                        child: Center(
                                          child: Text(StringContent.cancel.text,
                                              textAlign: TextAlign.center,
                                              style: MyTextStyle.weight700With(
                                                      size: 16.height,
                                                      lineHeight: 23.height)
                                                  .copyWith(
                                                      color: Colors.white)),
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    GestureDetector(
                                      onTap: () {
                                        context
                                            .read<ManagerVtuberCubit>()
                                            .senTemplateMessage();
                                      },
                                      child: Container(
                                        height: 40.height,
                                        width: 141.width,
                                        decoration: BoxDecoration(
                                          color: MyColor.teriary500,
                                          border: Border.all(
                                              color: MyColor.teriary300,
                                              width: 3.width),
                                          borderRadius:
                                              BorderRadius.circular(16.height),
                                        ),
                                        child: Center(
                                          child: Text(StringContent.sendTemplate.text,
                                              textAlign: TextAlign.center,
                                              style: MyTextStyle.weight700With(
                                                      size: 16.height,
                                                      lineHeight: 23.height)
                                                  .copyWith(
                                                      color: Colors.white)),
                                        ),
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                          )
                        : const SizedBox.shrink()
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 10,
              right: 0,
              child: !state.openPopupAddNew
                  ? GestureDetector(
                      onTap: () {
                        context
                            .read<ManagerVtuberCubit>()
                            .onPopupAddMessage(isUpdateAction: false);
                      },
                      child: Container(
                        width: 56.width,
                        height: 56.height,
                        decoration: BoxDecoration(
                            color: MyColor.primary300,
                            borderRadius: BorderRadius.circular(1000),
                            border: Border.all(
                                color: MyColor.primary500, width: 2.height)),
                        child: Center(
                            child: Icon(
                          Icons.add,
                          size: 40.height,
                          color: Colors.white,
                        )),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            Positioned.fill(
              child: state.status == VtuberStatus.loading
                  ? const Center(child: CircularProgressIndicator())
                  : const SizedBox.shrink(),
            )
          ],
        );
      },
    );
  }
}
