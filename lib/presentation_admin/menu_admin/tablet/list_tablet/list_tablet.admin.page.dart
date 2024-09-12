import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/data/repositories/admin_repos.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/list_tablet/tablet_item.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

import 'tablet.item.admin.cubit.dart';

class ListTabletAdmin extends StatelessWidget {
  const ListTabletAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TabletAdminCubit, TabletAdminState>(
      buildWhen: (previous, current) =>
          previous.listTablet != current.listTablet ||
          previous.listTabletChange != current.listTabletChange,
      builder: (context, state) {
        return (state.listTablet.isEmpty)
            ? (state.loadListTabletDone)
                ? Center(
                    child: Text(StringContent.noData.text),
                  )
                : const SizedBox(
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
                  return BlocProvider(
                    lazy: false,
                    create: (context) => TabletItemAdminCubit(
                      tabletItemAdmin: state.listTablet[index],
                      adminRepo: context.read<AdminRepo>(),
                      callBack: () {
                        context.read<TabletAdminCubit>().getListTabletAdmin();
                      },
                    ),
                    child: TabletItemsAdmin(
                      hasGuestTime: state.listTablet[index].hadGuestTime ?? "",
                    ),
                  );
                });
      },
    );
  }
}
