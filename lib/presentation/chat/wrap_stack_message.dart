import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/data/model/enum/page_view.enum.dart';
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
                                  padding: state.currentPageView ==
                                          TypePageView.call.index
                                      ? const EdgeInsets.only(
                                          top: 85, bottom: 96, right: 25)
                                      : const EdgeInsets.only(
                                          top: 25, right: 25),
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
