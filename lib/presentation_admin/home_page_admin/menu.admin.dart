import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/presentation_admin/home_page_admin/encall_outside_cubit/endcall_outside_cubit.dart';
import 'package:lapaz/presentation_admin/home_page_admin/icon_menu_admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/call/call_admin_cubit/call_admin_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/talet.admin.dart';

class MenuAdmin extends StatelessWidget {
  final IconLeftMenuAdminType type;
  const MenuAdmin({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: buildMenuAdmin(type),
    );
  }
}

Widget buildMenuAdmin(IconLeftMenuAdminType type) {
  switch (type) {
    case IconLeftMenuAdminType.tablet:
      return RepositoryProvider(
        create: (context) => CallRepo(),
        child: BlocProvider(
          create: (context) => CallAdminCubit(
              onEndCall: () {
                context.read<TabletAdminCubit>().showChat(
                    roomVtuberId:
                        context.read<TabletAdminCubit>().state.roomVtuber,
                    roomSelectedId: context
                        .read<TabletAdminCubit>()
                        .state
                        .tabletSelectedId);
              },
              adminRepo: context.read<AdminRepo>(),
              callRepo: context.read<CallRepo>()),
          child: BlocListener<EndcallOutsideCubit, EndcallOutsideState>(
            listenWhen: (previous, current) =>
                previous.endCall != current.endCall,
            listener: (context, state) {
              if (state.endCall == true) {
                context.read<CallAdminCubit>().endCall(onSuccess: (onSuccess) {
                  context.read<TabletAdminCubit>().showListTablet();
                }, onError: (onError) {
                  context.showErrorDialog(title: 'error', content: onError);
                });
              }
            },
            child: const TabletAdminMenu(),
          ),
        ),
      );
    case IconLeftMenuAdminType.speaker:
      return const SizedBox();
    case IconLeftMenuAdminType.zone:
      return const SizedBox();
    case IconLeftMenuAdminType.device:
      return const SizedBox();
    case IconLeftMenuAdminType.product:
      return const SizedBox();
    case IconLeftMenuAdminType.order:
      return const SizedBox();
    case IconLeftMenuAdminType.vtuber:
      return const SizedBox();
    case IconLeftMenuAdminType.background:
      return const SizedBox();
  }
}
