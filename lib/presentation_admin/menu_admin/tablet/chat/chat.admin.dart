import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/manager_chat.dart';

import '../../../../data/repositories/user_repo.dart';
import '../tablet_admin_cubit/tablet_admin_cubit.dart';
import 'all_cubit_chat/conversation_kitchen_cubit/conversation_kitchen_cubit.dart';
import 'all_cubit_chat/conversation_operation_cubit/conversation_operation_cubit.dart';
import 'all_cubit_chat/conversation_order_cubit/conversation_order_cubit.dart';
import 'all_cubit_chat/conversation_vtuber_cubit/conversation_vtuber_cubit.dart';

class ChatAdmin extends StatelessWidget {
  const ChatAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    var stateAdmin = context.watch<TabletAdminCubit>().state;
    var currentUserId = context.read<UserRepository>().getUser()?.id ?? 0;
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          lazy: false,
          create: (context) => ConversationVtuberCubit(
              tabletId: stateAdmin.tabletSelectedId,
              currentUserId: currentUserId,
              roomVtuber: stateAdmin.roomVtuber),
        ),
        BlocProvider(
          lazy: false,
          create: (context) => ConversationOrderCubit(
            tabletId: stateAdmin.tabletSelectedId,
            currentUserId: currentUserId,
          ),
        ),
        BlocProvider(
          lazy: false,
          create: (context) => ConversationOperationCubit(
            tabletId: stateAdmin.tabletSelectedId,
            currentUserId: currentUserId,
          ),
        ),
        BlocProvider(
          lazy: false,
          create: (context) => ConversationKitchenCubit(
            tabletId: stateAdmin.tabletSelectedId,
            currentUserId: currentUserId,
          ),
        ),
      ],
      child: const Row(
        children: [
          ManagerChat(),
          Expanded(
            child: ConversationAdmin(),
          ),
        ],
      ),
    );
  }
}
