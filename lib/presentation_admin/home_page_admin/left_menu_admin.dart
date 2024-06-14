import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/presentation_admin/home_page_admin/icon_menu_admin.dart';
import 'package:lapaz/presentation_admin/home_page_admin/menu_admin_cubit/menu_admin_cubit.dart';

class LeftMenuAdmin extends StatelessWidget {
  const LeftMenuAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76.0.toSizeWidth,
      height: MediaQuery.of(context).size.height - 72.0.toSizeHeight,
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: MyColor.neutral100),
        ),
      ),
      child: BlocBuilder<MenuAdminCubit, MenuAdminState>(
        buildWhen: (previous, current) =>
            previous.typeSelected != current.typeSelected,
        builder: (context, state) {
          return Column(
            children: [
              IconMenuAdmin(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuAdminType.tablet),
              IconMenuAdmin(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuAdminType.speaker),
              IconMenuAdmin(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuAdminType.zone),
              IconMenuAdmin(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuAdminType.device),
              IconMenuAdmin(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuAdminType.product),
              IconMenuAdmin(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuAdminType.order),
              IconMenuAdmin(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuAdminType.vtuber),
              IconMenuAdmin(
                  typeSelect: state.typeSelected,
                  type: IconLeftMenuAdminType.background),
            ],
          );
        },
      ),
    );
  }
}
