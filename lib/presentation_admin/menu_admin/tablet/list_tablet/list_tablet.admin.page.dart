import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/list_tablet/tablet_item.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

class ListTabletAdmin extends StatelessWidget {
  const ListTabletAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisSpacing: 24.height,
          mainAxisSpacing: 24.width,
          crossAxisCount: 4,
        ),
        itemBuilder: (context, index) {
          return WrapDisableMultiClick(
              onTap: () {
                context.showLoadingDialog(callback: (dialog) {
                  context.read<TabletAdminCubit>().getRoomVtuber(
                        tabletId: 1,
                        roomVtuber: (roomVtuber) {
                          dialog.pop();
                          context.read<TabletAdminCubit>().showChat();
                        },
                        err: (err) {
                          dialog.pop();
                          context
                              .read<ErrorCubit>()
                              .showDialog(messageErr: err.content ?? '');
                        },
                      );
                });
              },
              child: const TabletItemsAdmin());
        });
  }
}
