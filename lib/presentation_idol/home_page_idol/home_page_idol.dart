import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/user_repo.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';
import 'calendar/calendar.cubit.dart';
import 'calendar/calendar.page.dart';
import 'header/header_homepage_talent.dart';
import 'icon_menu_idol.dart';
import 'left_menu_admin.dart';
import 'menu_talent_cubit/menu_talent_cubit.dart';

class TalentHomePage extends StatelessWidget {
  const TalentHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var name = context.read<UserRepository>().getUser()?.name ?? '';
    setTitleWeb(title: 'V-CAST|予約詳細');
    print('--name talent; $name');
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            const HeaderHomePageTalent(),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LeftMenuIdol(),
                  Expanded(
                    child: BlocBuilder<MenuTalentCubit, MenuTalentState>(
                      buildWhen: (previous, current) =>
                          previous.typeSelected != current.typeSelected,
                      builder: (context, state) {
                        return HomePageIdol(type: state.typeSelected);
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

class HomePageIdol extends StatelessWidget {
  final IconLeftMenuIdolType type;
  const HomePageIdol({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return buildMenuTalent(type);
  }
}

Widget buildMenuTalent(IconLeftMenuIdolType type) {
  switch (type) {
    case IconLeftMenuIdolType.calendar:
      return MultiBlocProvider(providers: [
        BlocProvider(
          lazy: false,
          create: (context) => CalendarCubit(),
        ),
      ], child: const CalendarPage());
    case IconLeftMenuIdolType.messsage:
      return const SizedBox();
  }
}
