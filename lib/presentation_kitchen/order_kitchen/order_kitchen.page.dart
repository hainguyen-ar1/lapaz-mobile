import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';

class OrderKitchenPage extends StatelessWidget {
  const OrderKitchenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<AuthenticationRepository>().logOut();
      },
      child: const Text('LOGOUT'),
    );
  }
}
