import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/widget/call_view.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_order_cubit/conversation_order_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_order.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

class CallAdmin extends StatelessWidget {
  const CallAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    var stateAdmin = context.watch<TabletAdminCubit>().state;
    var currentUserId = context.read<UserRepository>().getUser()?.id ?? 0;
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 711.width,
            height: 672.height,
            decoration: const BoxDecoration(
                border: Border(right: BorderSide(color: MyColor.neutral100))),
            child: const CallViewAdmin(),
          ),
          SizedBox(
            width: 346.width,
            height: 672.height,
            // child: ConversationInCallAdmin(),
            child: RepositoryProvider(
              create: (context) => ConversationGlobalRepository(),
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(
                    lazy: false,
                    create: (context) => ConversationOrderCubit(
                      tabletId: stateAdmin.tabletSelectedId,
                      currentUserId: currentUserId,
                    ),
                  ),
                  BlocProvider(
                    lazy: false,
                    create: (context) => RecordInputGlobalCubit(
                        type: ConversationType.adminOrder),
                  ),
                ],
                child: ConversationOrderPage(
                  roomOrder: stateAdmin.roomOrder,
                  maxWidth: 430.width,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
