import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_admin/home_page_admin/encall_outside_cubit/endcall_outside_cubit.dart';
import 'package:lapaz/presentation_admin/home_page_admin/header/header_homepage_admin.dart';
import 'package:lapaz/presentation_admin/home_page_admin/left_menu_admin.dart';
import 'package:lapaz/presentation_admin/home_page_admin/menu.admin.dart';
import 'package:lapaz/presentation_admin/home_page_admin/menu_admin_cubit/menu_admin_cubit.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var name = context.read<UserRepository>().getUser()?.name ?? '';
    print('--name amdinm; $name');
    setTitleWeb(title: 'V-CAST|端末管理');
    return Scaffold(
      body: BlocProvider(
        lazy: false,
        create: (context) => EndcallOutsideCubit(),
        child: Column(
          children: [
            const HeaderHomePageAdmin(),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LeftMenuAdmin(),
                  Expanded(
                    child: BlocBuilder<MenuAdminCubit, MenuAdminState>(
                      buildWhen: (previous, current) =>
                          previous.typeSelected != current.typeSelected,
                      builder: (context, state) {
                        return MenuAdmin(type: state.typeSelected);
                      },
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
