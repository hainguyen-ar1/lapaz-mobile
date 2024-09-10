import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/get_user_web_cubit/get_user_web_cubit.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/left_menu.kitchen.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu.kitchen.dart';
import 'package:lapaz/presentation_kitchen/home_page_kitchen/menu_kitchen_cubit/menu_kitchen_cubit.dart';

class HomePageKitchen extends StatelessWidget {
  const HomePageKitchen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const LeftMenuKitchen(),
          Expanded(
            child: BlocBuilder<MenuKitchenCubit, MenuKitchenState>(
              buildWhen: (previous, current) =>
                  previous.typeSelected != current.typeSelected,
              builder: (context, state) {
                return MenuKitchen(type: state.typeSelected);
              },
            ),
          )
        ],
      ),
    );
  }
}
