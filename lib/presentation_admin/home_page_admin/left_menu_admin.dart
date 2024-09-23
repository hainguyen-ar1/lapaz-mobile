import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_admin/home_page_admin/icon_menu_admin.dart';
import 'package:lapaz/presentation_admin/home_page_admin/menu_admin_cubit/menu_admin_cubit.dart';
import 'package:url_launcher/url_launcher.dart';

class LeftMenuAdmin extends StatelessWidget {
  const LeftMenuAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 672.height,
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
                type: IconLeftMenuAdminType.tablet,
                onTap: () {},
              ),
              IconMenuAdmin(
                typeSelect: state.typeSelected,
                type: IconLeftMenuAdminType.speaker,
                onTap: () async {
                  await launchUrl(Uri.parse('/admin/vtubers'));
                },
              ),
              IconMenuAdmin(
                typeSelect: state.typeSelected,
                type: IconLeftMenuAdminType.order,
                onTap: () async {
                  await launchUrl(Uri.parse('/admin/orders'));
                },
              ),
              IconMenuAdmin(
                typeSelect: state.typeSelected,
                type: IconLeftMenuAdminType.zone,
                onTap: () async {
                  var storeId =
                      context.read<UserRepository>().getUser()?.storeId ?? 0;
                  await launchUrl(Uri.parse('/admin/stores/$storeId/zones'));
                },
              ),
              IconMenuAdmin(
                typeSelect: state.typeSelected,
                type: IconLeftMenuAdminType.device,
                onTap: () async {
                  await launchUrl(Uri.parse('/admin/products'));
                },
              ),
              IconMenuAdmin(
                typeSelect: state.typeSelected,
                type: IconLeftMenuAdminType.product,
                onTap: () async {
                  await launchUrl(Uri.parse('/admin/products'));
                },
              ),
              IconMenuAdmin(
                typeSelect: state.typeSelected,
                type: IconLeftMenuAdminType.vtuber,
                onTap: () async {
                  await launchUrl(Uri.parse('/admin/idols'));
                },
              ),
              IconMenuAdmin(
                typeSelect: state.typeSelected,
                type: IconLeftMenuAdminType.background,
                onTap: () async {
                  await launchUrl(Uri.parse('/admin/background_stores'));
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
