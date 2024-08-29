import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_kitchen_cubit/conversation_kitchen_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_operation_cubit/conversation_operation_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_kitchen.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_operation.page.dart';
import 'package:lapaz/presentation_kitchen/chat_kitchen/manager_chat.kitchen.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu_kitchen_cubit/menu_kitchen_cubit.dart';

class ChatKitchenPage extends StatelessWidget {
  const ChatKitchenPage({super.key});

  @override
  Widget build(BuildContext context) {
    var currentUserId = context.read<UserRepository>().getUser()?.id ?? 0;
    return Row(
      children: [
        Container(
          width: 400.width,
          height: 1080.height,
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              right: BorderSide(
                color: MyColor.neutral100,
                width: 1.0,
              ),
            ),
          ),
          child: const ManagerChatKitchen(),
        ),
        Expanded(
          child: SizedBox(
            width: 1444.width,
            height: double.infinity,
            child: PageView(
              controller: context.read<MenuKitchenCubit>().pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                RepositoryProvider(
                  create: (context) => ConversationGlobalRepository(),
                  child: MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        lazy: false,
                        create: (context) => RecordInputGlobalCubit(
                            type: ConversationType.adminOperation),
                      ),
                    ],
                    child: BlocBuilder<MenuKitchenCubit, MenuKitchenState>(
                      buildWhen: (previous, current) =>
                          previous.tableSelected != current.tableSelected,
                      builder: (context, state) {
                        var room = context
                            .read<MenuKitchenCubit>()
                            .state
                            .tableMapRoom[state.tableSelected];
                        return BlocProvider(
                          create: (context) => ConversationOperationCubit(
                              tabletId: state.tableSelected,
                              currentUserId: currentUserId),
                          child: SizedBox(
                            width: 1444.width,
                            height: double.infinity,
                            child: ConversationOperationPage(
                                roomOperation: room ?? 0, maxWidth: 420.width),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                RepositoryProvider(
                  create: (context) => ConversationGlobalRepository(),
                  child: MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        lazy: false,
                        create: (context) => RecordInputGlobalCubit(
                            type: ConversationType.adminKitchen),
                      ),
                    ],
                    child: BlocBuilder<MenuKitchenCubit, MenuKitchenState>(
                      buildWhen: (previous, current) =>
                          previous.tableSelectedKitchen !=
                          current.tableSelectedKitchen,
                      builder: (context, state) {
                        var room = context
                            .read<MenuKitchenCubit>()
                            // .read<ManagerChatKitchenCubit>()
                            .state
                            // .tableMapRoom[1];
                            .tableMapRoomKitchen[state.tableSelectedKitchen];
                        return BlocProvider(
                          create: (context) => ConversationKitchenCubit(
                              tabletId: state.tableSelectedKitchen,
                              currentUserId: currentUserId),
                          child: SizedBox(
                            width: 1444.width,
                            height: double.infinity,
                            child: ConversationKitchenPage(
                                roomKitchen: room ?? 0, maxWidth: 420.width),
                          ),
                        );
                      },
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        //get chat cubit by map in menukitchen cubit
      ],
    );
  }
}
