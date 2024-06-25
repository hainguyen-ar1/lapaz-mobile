import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/repositories/conversation_global.repo.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_kitchen_cubit/conversation_kitchen_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_operation_cubit/conversation_operation_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_order_cubit/conversation_order_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/conversation_vtuber_cubit/conversation_vtuber_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_kitchen.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_operation.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_order.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/conversation_vtuber.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

class ConversationAdmin extends StatelessWidget {
  const ConversationAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    print('builder outside');
    var stateAdmin = context.watch<TabletAdminCubit>().state;
    var currentUserId = context.read<UserRepository>().getUser()?.id ?? 0;

    return SizedBox(
      width: 711.width,
      height: 672.height,
      child: PageView(
        controller: context.read<TabletAdminCubit>().pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          RepositoryProvider(
            create: (context) => ConversationGlobalRepository(),
            child: MultiBlocProvider(
              providers: [
                BlocProvider(
                  lazy: false,
                  create: (context) => ConversationVtuberCubit(
                      tabletId: stateAdmin.tabletSelectedId,
                      currentUserId: currentUserId,
                      roomVtuber: stateAdmin.roomVtuber),
                ),
                BlocProvider(
                  create: (context) => RecordInputGlobalCubit(
                      type: ConversationType.adminVtuber),
                ),
              ],
              child: ConversationVtuberPage(
                maxWidth: 430.width,
                roomVtuber: stateAdmin.roomVtuber,
              ),
            ),
          ),
          RepositoryProvider(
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
                  create: (context) =>
                      RecordInputGlobalCubit(type: ConversationType.adminOrder),
                ),
              ],
              child: ConversationOrderPage(
                roomOrder: stateAdmin.roomOrder,
                maxWidth: 430.width,
              ),
            ),
          ),
          RepositoryProvider(
            create: (context) => ConversationGlobalRepository(),
            child: MultiBlocProvider(
              providers: [
                BlocProvider(
                  lazy: false,
                  create: (context) => ConversationOperationCubit(
                    tabletId: stateAdmin.tabletSelectedId,
                    currentUserId: currentUserId,
                  ),
                ),
                BlocProvider(
                  lazy: false,
                  create: (context) => RecordInputGlobalCubit(
                      type: ConversationType.adminOperation),
                ),
              ],
              child: ConversationOperationPage(
                roomOperation: stateAdmin.roomOperation,
                maxWidth: 430.width,
              ),
            ),
          ),
          RepositoryProvider(
            create: (context) => ConversationGlobalRepository(),
            child: MultiBlocProvider(
              providers: [
                BlocProvider(
                  lazy: false,
                  create: (context) => ConversationKitchenCubit(
                    tabletId: stateAdmin.tabletSelectedId,
                    currentUserId: currentUserId,
                  ),
                ),
                BlocProvider(
                  create: (context) => RecordInputGlobalCubit(
                      type: ConversationType.adminKitchen),
                ),
              ],
              child: ConversationKitchenPage(
                roomKitchen: stateAdmin.roomKitchen,
                maxWidth: 430.width,
              ),
            ),
          )
        ],
      ),
    );
  }
}
