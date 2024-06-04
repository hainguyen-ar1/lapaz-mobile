import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/data/repositories/idol_repo.dart';
import 'package:lapaz/presentation/splash/authentication/authentication.bloc.dart';
import 'package:lapaz/presentation_idol/switch_table/switch_table.popup.dart';
import 'package:lapaz/presentation_idol/switch_table/switch_table_cubit/switch_table_cubit.dart';
import 'package:lapaz/router/router.path.dart';

class HomePageIdol extends StatelessWidget {
  const HomePageIdol({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Column(
          children: [
            const Text(
              'Homepage idol',
            ),
            WrapDisableMultiClick(
              onTap: () {
                context.push(MainRouterPath.routerIdolCallPage, extra: '1');
              },
              child: Container(
                height: 100,
                width: 100,
                color: Colors.red,
              ),
            ),
            GestureDetector(
              onTap: () {
                context
                    .read<AuthenticationBloc>()
                    .add(const AuthenticationLogoutRequested());
              },
              child: const Text('LOGOUT'),
            ),
            GestureDetector(
              onTap: () {
                var switchTableCubitOutside = context.read<SwitchTableCubit>();
                var idolRepoOutside = context.read<IdolRepo>();
                showDialog(
                    context: context,
                    builder: (context) => RepositoryProvider(
                          create: (context) => idolRepoOutside,
                          child: BlocProvider(
                            create: (context) => switchTableCubitOutside,
                            child: const SwitchTable(),
                          ),
                        ));
              },
              child: const Text('SHOW SWITCH TABLE'),
            ),
          ],
        ),
      ),
    );
  }
}
