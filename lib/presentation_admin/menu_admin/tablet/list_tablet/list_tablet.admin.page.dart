import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/list_tablet/tablet_item.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

class ListTabletAdmin extends StatelessWidget {
  const ListTabletAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TabletAdminCubit, TabletAdminState>(
      buildWhen: (previous, current) =>
          previous.listTablet != current.listTablet,
      builder: (context, state) {
        return (state.listTablet.isEmpty)
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(),
              )
            : GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 234 / 218,
                  mainAxisSpacing: 24.height,
                  crossAxisSpacing: 24.width,
                ),
                itemCount: state.listTablet.length,
                itemBuilder: (context, index) {
                  return WrapDisableMultiClick(
                    onTap: () {
                      var selectIdTablet = state.listTablet[index].id ?? 0;
                      context
                          .read<TabletAdminCubit>()
                          .selectTablet(id: selectIdTablet);
                      context.showLoadingDialog(callback: (dialog) async {
                        context.read<TabletAdminCubit>().getRoomVtuber(
                              tabletId: selectIdTablet,
                              roomVtuber: (roomVtuber) {
                                dialog.pop();
                                context.read<TabletAdminCubit>().showChat(
                                    roomVtuberId: roomVtuber,
                                    roomSelectedId: selectIdTablet);
                              },
                              err: (err) {
                                dialog.pop();
                                context.showErrorDialog(
                                    title: "Error", content: err.content ?? '');
                              },
                            );
                      });
                    },
                    child: TabletItemsAdmin(
                      tabletItemAdmin: state.listTablet[index],
                    ),
                  );
                });
      },
    );
  }
}
