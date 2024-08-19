import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/call.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/call_admin_cubit/call_admin_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/chat.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/list_tablet/list_tablet.admin.page.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

class TabletAdminMenu extends StatelessWidget {
  const TabletAdminMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (didPop) {
        context.read<CallAdminCubit>().close();
      },
      child: BlocBuilder<TabletAdminCubit, TabletAdminState>(
        buildWhen: (previous, current) =>
            previous.screenShow != current.screenShow,
        builder: (context, state) {
          return AnimatedSwitcher(
              duration: const Duration(milliseconds: 1000),
              child: buildTabletAdminMenu(screenShow: state.screenShow));
        },
      ),
    );
  }
}

Widget buildTabletAdminMenu({required TabletAdminScreenShow screenShow}) {
  switch (screenShow) {
    case TabletAdminScreenShow.listTablet:
      return Padding(
        padding: EdgeInsets.only(
          left: 24.width,
          top: 24.height,
          right: 24.width,
        ),
        child: const ListTabletAdmin(),
      );
    case TabletAdminScreenShow.chat:
      return const ChatAdmin();
    case TabletAdminScreenShow.call:
      return const CallAdmin();
  }
}
