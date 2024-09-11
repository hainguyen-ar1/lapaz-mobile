import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_operation_cubit/conversation_operation_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_operation.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_vtuber.page.dart';
import 'package:lapaz/presentation_idol/call_idol/manager_idol_cubit/manager_idol_cubit.dart';
import 'package:lapaz/presentation_idol/chat_manager_operation/header_chat.manager.operation.dart';
import 'package:lapaz/presentation_idol/chat_manager_operation/manager_chat.idol.dart';

import '../../presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_vtuber_cubit/conversation_vtuber_cubit.dart';

class ChatManagerOperation extends StatelessWidget {
  const ChatManagerOperation({super.key});

  @override
  Widget build(BuildContext context) {
    var currentUserId = context.read<UserRepository>().getUser()?.id ?? 0;
    return BlocBuilder<ManagerIdolCubit, ManagerIdolState>(
      buildWhen: (previous, current) =>
          previous.roomVtuber != current.roomVtuber &&
          previous.roomOperation != current.roomOperation,
      builder: (context, state) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              lazy: false,
              create: (context) => ConversationVtuberCubit(
                  tabletId: context.read<ManagerIdolCubit>().tabletId,
                  currentUserId: currentUserId,
                  roomVtuber: state.roomVtuber),
            ),
            BlocProvider(
              lazy: false,
              create: (context) => ConversationOperationCubit(
                tabletId: context.read<ManagerIdolCubit>().tabletId,
                currentUserId: currentUserId,
              ),
            ),
          ],
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const HeaderChatManagerOperation(),
              Row(
                children: [
                  const ManagerChatIdol(),
                  Container(
                    height: MediaQuery.of(context).size.height - 72.height,
                    width: 1444.width,
                    color: Colors.black.withOpacity(0.1),
                    child: PageView(
                      controller:
                          context.read<ManagerIdolCubit>().pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        (state.roomVtuber == 0)
                            ? const Center(
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeAlign: 2,
                                  ),
                                ),
                              )
                            : RepositoryProvider(
                                create: (context) =>
                                    ConversationGlobalRepository(),
                                child: MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      create: (context) =>
                                          RecordInputGlobalCubit(
                                              type:
                                                  ConversationType.adminVtuber),
                                    ),
                                  ],
                                  child: ConversationVtuberPage(
                                    maxWidth: 430.width,
                                    roomVtuber: 1,
                                  ),
                                ),
                              ),
                        (state.roomOperation == 0)
                            ? const Center(
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeAlign: 2,
                                  ),
                                ),
                              )
                            : RepositoryProvider(
                                create: (context) =>
                                    ConversationGlobalRepository(),
                                child: MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      lazy: false,
                                      create: (context) =>
                                          RecordInputGlobalCubit(
                                              type: ConversationType
                                                  .adminOperation),
                                    ),
                                  ],
                                  child: ConversationOperationPage(
                                    roomOperation: state.roomOperation,
                                    maxWidth: 430.width,
                                  ),
                                ),
                              ),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        );
      },
    );
  }
}
