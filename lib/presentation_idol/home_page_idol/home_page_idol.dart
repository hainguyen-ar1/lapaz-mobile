import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/presentation/splash/authentication/authentication.bloc.dart';

class HomePageIdol extends StatelessWidget {
  const HomePageIdol({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const Text(
              'Homepage idol',
            ),
            GestureDetector(
              onTap: () {
                context
                    .read<AuthenticationBloc>()
                    .add(const AuthenticationLogoutRequested());
              },
              child: const Text('LOGOUT'),
            )
          ],
        ),
      ),
    );
  }
}
