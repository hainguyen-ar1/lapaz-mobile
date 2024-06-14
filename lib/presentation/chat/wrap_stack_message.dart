import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/presentation/chat/message_popup.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';

class WrapStackMessage extends StatelessWidget {
  final Widget child;
  const WrapStackMessage({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(child: child),
        BlocBuilder<NavbarCubit, NavbarState>(
          buildWhen: (previous, current) =>
              previous != current &&
              previous.showMessagePopup != current.showMessagePopup,
          builder: (context, state) {
            return state.showMessagePopup
                ? Row(
                    children: [
                      const Spacer(),
                      BlocBuilder<NavbarCubit, NavbarState>(
                        buildWhen: (previous, current) =>
                            previous != current &&
                            (previous.currentPageView !=
                                    current.currentPageView ||
                                previous.showNavBar != current.showNavBar),
                        builder: (context, state) {
                          return state.showNavBar
                              ? Padding(
                                  padding: EdgeInsets.only(
                                      top: 85.height,
                                      bottom: 119.height,
                                      right: 25.width),
                                  child: const MessagePopup(),
                                )
                              : const SizedBox();
                        },
                      ),
                    ],
                  )
                : const SizedBox();
          },
        )
      ],
    );
  }
}
