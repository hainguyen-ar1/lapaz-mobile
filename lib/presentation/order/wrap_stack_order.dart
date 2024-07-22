import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/order/menu_cubit/menu_cubit.dart';
import 'package:lapaz/presentation/order/order.page.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';

class WrapStackOrder extends StatelessWidget {
  final Widget child;
  const WrapStackOrder({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: child,
        ),
        BlocProvider(
          lazy: false,
          create: (context) => ReceptionCubit(),
          child: BlocProvider(
            lazy: false,
            create: (context) => MenuCubit(),
            child: BlocBuilder<NavbarCubit, NavbarState>(
              buildWhen: (previous, current) =>
                  previous.showOrderStack != current.showOrderStack,
              builder: (context, state) {
                return state.showOrderStack
                    ? const OrderPage()
                    : const SizedBox();
              },
            ),
          ),
        ),
      ],
    );
  }
}
